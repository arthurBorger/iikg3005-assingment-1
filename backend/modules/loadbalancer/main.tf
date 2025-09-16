
resource "openstack_lb_loadbalancer_v2" "lb" {
  name        = "tf-loadbalancer"
  description = "Terraform managed load balancer"
  vip_subnet_id = data.terraform_remote_state.network.outputs.subnets["subnet1"].id
  flavor_id   = data.openstack_lb_flavor_v2.loadbalancer.id
  admin_state_up = true
}