output "tfnetwork_internal_id" {
  value       = openstack_networking_network_v2.tfnetwork_internal.id
  description = "ID of the internal network"
}
output "subnets" {
  description = "Subnets keyed by your subnet_config keys"
  value = {
    for key, s in openstack_networking_subnet_v2.subnets :
    key => {
      id   = s.id
      name = s.name
      cidr = s.cidr
    }
  }
}
