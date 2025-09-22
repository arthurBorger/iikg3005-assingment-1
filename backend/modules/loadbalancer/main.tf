resource "openstack_lb_loadbalancer_v2" "lb" {
  name        = "tf-loadbalancer"
  description = "Terraform managed load balancer"
  vip_subnet_id = data.openstack_networking_subnet_v2.vip_subnet.id
  flavor_id   = data.openstack_lb_flavor_v2.loadbalancer.id
  admin_state_up = true
  security_group_ids    = [openstack_networking_secgroup_v2.lb_vip_clients.id]
}

resource "openstack_lb_listener_v2" "listener" {
  name            = "listener"
  protocol        = "HTTP"
  protocol_port   = 8080
  loadbalancer_id = openstack_lb_loadbalancer_v2.lb.id
}

resource "openstack_lb_pool_v2" "pool" {
  name            = "pool"
  protocol        = "HTTP"
  lb_method       = "ROUND_ROBIN"
  listener_id = openstack_lb_listener_v2.listener.id
}

resource "openstack_lb_monitor_v2" "monitor" {
  pool_id     = openstack_lb_pool_v2.pool.id
  type        = "PING"
  delay       = 20
  timeout     = 10
  max_retries = 5
}

# TODO refactor out
resource "openstack_networking_secgroup_v2" "lb_vip_clients" {
  name        = "lb-vip-clients"
  description = "Allow clients to reach the LB VIP on 8080"
}

resource "openstack_networking_secgroup_rule_v2" "vip_ingress_http" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 8080
  port_range_max    = 8080
  remote_ip_prefix  = "0.0.0.0/0" # tighten to your office/VPN CIDRs if desired
  security_group_id = openstack_networking_secgroup_v2.lb_vip_clients.id
}