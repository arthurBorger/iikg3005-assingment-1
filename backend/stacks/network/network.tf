# Allocate a floating IP from that network 
/*
resource "openstack_networking_floatingip_v2" "fip" {
  pool = data.openstack_networking_network_v2.ntnu_internal.name
}
*/
# Internal network
resource "openstack_networking_network_v2" "tfnetwork_internal" {
  name = var.network_name
  admin_state_up = "true"
}

# Subnets
resource "openstack_networking_subnet_v2" "subnets" {
  for_each   = var.subnet_config

  name       = each.key
  network_id = openstack_networking_network_v2.tfnetwork_internal.id
  cidr       = each.value.cidr
  ip_version = 4
  enable_dhcp = true

  # set DNS if provided
  dns_nameservers = each.value.dns
}

# Router
resource "openstack_networking_router_v2" "tfnetwork" {
  name                = var.router_name
  admin_state_up      = true
  external_network_id = var.network_id
}


# Router interfaces to connect subnets to router
resource "openstack_networking_router_interface_v2" "router_interfaces" {
  for_each = openstack_networking_subnet_v2.subnets

  router_id = openstack_networking_router_v2.tfnetwork.id
  subnet_id = each.value.id
}
