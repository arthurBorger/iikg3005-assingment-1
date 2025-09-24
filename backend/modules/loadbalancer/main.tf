# SG for clients -> VIP (attach this to the LB)
module "lb_vip_clients_sg" {
  source      = "../../modules/security_group"
  name        = "lb-vip-clients"
  description = "Clients can reach the LB VIP on 8080"
  port_range_min = 8080
  port_range_max = 8080
}

resource "openstack_lb_loadbalancer_v2" "lb" {
  name           = "tf-loadbalancer"
  description    = "Terraform managed load balancer"
  vip_subnet_id  = var.subnet_id
  flavor_id      = data.openstack_lb_flavor_v2.loadbalancer.id
  admin_state_up = true
  security_group_ids  = [module.lb_vip_clients_sg.id]
}

resource "openstack_lb_listener_v2" "listener" {
  name            = "listener"
  protocol        = "HTTP"
  protocol_port   = 8080
  loadbalancer_id = openstack_lb_loadbalancer_v2.lb.id
}

resource "openstack_lb_pool_v2" "pool" {
  name        = "pool"
  protocol    = "HTTP"
  lb_method   = "ROUND_ROBIN"
  listener_id = openstack_lb_listener_v2.listener.id
}

resource "openstack_lb_monitor_v2" "monitor" {
  pool_id     = openstack_lb_pool_v2.pool.id
  type        = "PING"   # If you switch to HTTP later, you can drop ICMP on backends
  delay       = 20
  timeout     = 10
  max_retries = 5
}


resource "openstack_lb_member_v2" "members" {
  pool_id       = openstack_lb_pool_v2.pool.id
  name          = var.lb_service_name
  protocol_port = 8080
}