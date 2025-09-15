# Look up the external/public network by its ID variable
data "openstack_networking_network_v2" "ntnu_internal" {
  network_id = var.network_id
}
