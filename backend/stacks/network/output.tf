/*
# Outputs for the floating IP address.
output "fip_address" {
  value       = openstack_networking_floatingip_v2.fip.address
  description = "Public floating IP assigned by OpenStack"
}
*/

# Output the ID of the internal network
output "tfnetwork_internal_id" {
  value       = openstack_networking_network_v2.tfnetwork_internal.id
  description = "ID of the internal network"
}

# Output of the created subnets
output "subnets" {
  value       = openstack_networking_subnet_v2.subnets
  description = "Map of subnets created"
}

