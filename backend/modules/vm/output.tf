output "id" {
  description = "The ID of the VM"
  value = openstack_compute_instance_v2.vm.id
}

output "ip" {
  description = "The IP address of the VM"
  value = openstack_compute_instance_v2.vm.access_ip_v4
}