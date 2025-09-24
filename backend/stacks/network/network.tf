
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

/* TODO Move to VM
# Load balancer security group
module "lb_security_group" {
  source      = "../../modules/security_group"
  name        = "loadbalancer_security_group"
  description = "Security group for load balancer"
  port_range_min = 8080
  port_range_max = 8080
}

# Load balancer
module "loadbalancer" {
  source      = "../../modules/loadbalancer"
  enable = true
  security_group_rule_id = module.lb_security_group.id
  subnet_id = openstack_networking_subnet_v2.subnets["subnet10"].id
  lb_service_name = "frontend"
}

*/