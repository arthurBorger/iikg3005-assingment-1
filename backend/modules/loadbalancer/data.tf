# Look up load balancer by its name
data "openstack_lb_flavor_v2" "loadbalancer" {
  name = var.loadbalancer_flavor
}

data "terraform_remote_state" "network" {
  backend = "http"
  config = {
    address  = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_network"
    username = "arthurbt"
  }
}

/*
# subnet to hold load balancer
data "openstack_networking_subnet_v2" "vip_subnet" {
  subnet_id = data.terraform_remote_state.network.outputs.subnets["subnet10"].id

  depends_on = [ data.terraform_remote_state.network ]
}
*/