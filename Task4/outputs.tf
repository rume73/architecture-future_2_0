output "vm_name" {
  description = "Имя созданной ВМ"
  value       = yandex_compute_instance.future2_vm.name
}

output "vm_external_ip" {
  description = "Публичный IP-адрес ВМ (NAT)"
  value       = yandex_compute_instance.future2_vm.network_interface[0].nat_ip_address
}

output "vm_internal_ip" {
  description = "Внутренний IP-адрес ВМ"
  value       = yandex_compute_instance.future2_vm.network_interface[0].ip_address
}

output "subnet_id" {
  description = "ID подсети"
  value       = yandex_vpc_subnet.future2_subnet.id
}