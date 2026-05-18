variable "sa_key_file" {
  type        = string
  sensitive   = true
  description = "Путь к authorized_key.json"
}

variable "yc_cloud_id" {
  type = string
}

variable "yc_folder_id" {
  type = string
}

variable "sa_id" {
  type        = string
  description = "ID сервисного аккаунта (начинается на aje...)"
}

variable "yc_zone" {
  type    = string
  default = "ru-central1-a"
}

variable "ssh_public_key" {
  type = string
}

variable "storage_access_key" {
  type      = string
  sensitive = true
}

variable "storage_secret_key" {
  type      = string
  sensitive = true
}

variable "bucket_name" {
  type = string
}

variable "image_path" {
  type = string
}

variable "instance_group_name" {
  type = string
}

variable "lamp_image_id" {
  type    = string
  default = "fd827b91d99psvq5fjit"
}

variable "network_name" {
  type    = string
  default = "lamp-network"
}

variable "subnet_name" {
  type    = string
  default = "lamp-public-subnet"
}

variable "subnet_cidr" {
  type    = string
  default = "192.168.10.0/24"
}

variable "nlb_name" {
  type    = string
  default = "lamp-nlb"
}