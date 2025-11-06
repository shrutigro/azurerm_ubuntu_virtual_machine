output "public_ip" {
  value = module.public_ip.ip_address
}

output "vm_id" {
  value = module.ubuntu_vm.vm_id
}