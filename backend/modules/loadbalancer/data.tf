# Look up load balancer by its name
data "openstack_lb_flavor_v2" "loadbalancer" {
  name = var.loadbalancer_flavor
}
