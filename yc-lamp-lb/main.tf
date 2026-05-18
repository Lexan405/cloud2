# ============================================
# 1. СЕТЬ
# ============================================
resource "yandex_vpc_network" "main" {
  name = var.network_name
}

resource "yandex_vpc_subnet" "public" {
  name           = var.subnet_name
  network_id     = yandex_vpc_network.main.id
  zone           = var.yc_zone
  v4_cidr_blocks = [var.subnet_cidr]
}

# ============================================
# 2. OBJECT STORAGE
# ============================================
resource "yandex_storage_bucket" "main" {
  bucket     = var.bucket_name
  access_key = var.storage_access_key
  secret_key = var.storage_secret_key
}

resource "yandex_storage_bucket_grant" "public_read" {
  bucket = yandex_storage_bucket.main.bucket
  
  grant {
    type        = "Group"
    uri        = "http://acs.amazonaws.com/groups/global/AllUsers"
    permissions = ["READ"]
  }
}

resource "yandex_storage_object" "image" {
  bucket       = yandex_storage_bucket.main.bucket
  key          = "uploads/${basename(var.image_path)}"
  source       = var.image_path
  access_key   = var.storage_access_key
  secret_key   = var.storage_secret_key
  content_type = "image/png"
}

# ============================================
# 3. INSTANCE GROUP
# ============================================
locals {
  image_url = "https://storage.yandexcloud.net/${yandex_storage_bucket.main.bucket}/uploads/${basename(var.image_path)}"
}

resource "yandex_compute_instance_group" "main" {
  name               = var.instance_group_name
  folder_id          = var.yc_folder_id
  description        = "LAMP Instance Group"
  service_account_id = var.sa_id

  instance_template {
    platform_id = "standard-v3"

    resources {
      cores  = 2
      memory = 2
    }

    boot_disk {
      initialize_params {
        image_id = var.lamp_image_id
        type     = "network-hdd"
        size     = 10
      }
    }

    network_interface {
      subnet_ids = [yandex_vpc_subnet.public.id]
      nat        = true
    }

    metadata = {
      ssh-keys  = "ubuntu:${var.ssh_public_key}"
      user-data = templatefile("${path.module}/templates/user-data.tpl", { image_url = local.image_url })
    }
  }

  scale_policy {
    fixed_scale { size = 3 }
  }

  deploy_policy {
    max_unavailable  = 1
    max_expansion    = 2
    startup_duration = 120
  }

  allocation_policy {
    zones = [var.yc_zone]
  }

  load_balancer {
    target_group_name = "${var.instance_group_name}-tg"
    
  }
}

# ============================================
# 4. NETWORK LOAD BALANCER
# ============================================
resource "yandex_lb_network_load_balancer" "main" {
  name        = var.nlb_name
  description = "NLB for LAMP Group"

  listener {
    name = "http"
    port = 80
    external_address_spec { ip_version = "ipv4" }
  }

  attached_target_group {
    target_group_id = yandex_compute_instance_group.main.load_balancer[0].target_group_id

    healthcheck {
      name               = "http"
      interval           = 10
      timeout            = 5
      unhealthy_threshold = 3
      healthy_threshold  = 2
      http_options {
        port = 80
        path = "/health.html"
      }
    }
  }
}