output "id" {
  description = "ID созданной ВМ"
  value       = vmmanager6_vm_qemu.vm.id
}
output "password" {
  description = "Пароль Администратора созданной ВМ"
  value       = vmmanager6_vm_qemu.vm.password
}
output "account" {
  description = "ID аккаунта Владельца ВМ"
  value       = vmmanager6_vm_qemu.vm.account
}
output "cluster" {
  description = "ID кластера, в котором размещена ВМ"
  value       = vmmanager6_vm_qemu.vm.cluster
}
output "node" {
  description = "IP узла, на котором размещена ВМ"
  value       = vmmanager6_vm_qemu.vm.node
}
output "ip_addresses" {
  description = "Список IPv4-адресов ВМ"
  value       = [for ip in vmmanager6_vm_qemu.vm.ip_addresses : ip.addr if ip.family == 2]
}
output "domain" {
  description = "Имя домена ВМ"
  value       = vmmanager6_vm_qemu.vm.domain
}
output "disks" {
  description = "Список дисков ВМ"
  value       = vmmanager6_vm_qemu.vm.disks
}
output "main_disk_id" {
  description = "ID основного диска ВМ"
  value       = vmmanager6_vm_qemu.vm.disk_id
}
output "all" {
  description = "Полный вывод информации о созданной ВМ"
  value       = vmmanager6_vm_qemu.vm
}