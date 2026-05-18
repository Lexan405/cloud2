output "load_balancer_ip" {
  description = "Публичный IP сетевого балансировщика"
  value       = one(one(yandex_lb_network_load_balancer.main.listener).external_address_spec).address
}

output "image_public_url" {
  description = "Публичная ссылка на загруженную картинку"
  value       = local.image_url
}

output "target_group_id" {
  description = "ID группы целей"
  value       = one(yandex_compute_instance_group.main.load_balancer[*].target_group_id)
}