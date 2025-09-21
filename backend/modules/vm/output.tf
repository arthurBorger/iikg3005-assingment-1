output "id" {
  description = "The ID of the VM"
  value = openstack_compute_instance_v2.vm.id
}

output "ip" {
  description = "The IP address of the VM"
  value = openstack_compute_instance_v2.vm.access_ip_v4
}

output "floating_ip" {
  description = "The floating IP address associated with the VM"
  value = openstack_networking_floatingip_associate_v2.fip_association.floating_ip
}

output "name" {
  description = "The name of the VM"
  value = openstack_compute_instance_v2.vm.name
}