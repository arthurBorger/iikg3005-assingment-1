/*
data "openstack_networking_subnet_v2" "subnet" {
  name = var.subnet_name
}
*/ 
# Port on your internal network (attach SGs here)
resource "openstack_networking_port_v2" "vm_port" {
  network_id = var.network_id
  security_group_ids = var.security_group_ids
  fixed_ip {
    subnet_id = var.subnet_id
  }
}

# Associate the floating IP to the instance
resource "openstack_networking_floatingip_v2" "fip_association" {
  pool    = "ntnu-internal"
  port_id = openstack_networking_port_v2.vm_port.id
}

# Server (VM) instance
resource "openstack_compute_instance_v2" "vm" {
  name            = var.name
  image_id = var.image_id
  flavor_name = var.flavor_name
  key_pair = var.keypair_name
  network {
    port = openstack_networking_port_v2.vm_port.id
  }
  user_data = var.cloudinit
}

# Volume attachment
module "attatchment_volume" {
  source = "../../modules/persistent_storage"
  count  = var.enable_volume ? 1 : 0
  name   = "attatchment_volume"
  size   = 1
}

# Attach volume to the instance if enabled
resource "openstack_compute_volume_attach_v2" "volume_attachment" {
  count       = var.enable_volume ? 1 : 0
  instance_id = openstack_compute_instance_v2.vm.id
  volume_id   = module.attatchment_volume[0].id
}

/* 
# Load balancer
module "loadbalancer" {
  source      = "../../modules/loadbalancer"
  count = var.enable_lb ? 1 : 0
  subnet_id = data.openstack_networking_subnet_v2.subnet.id
  lb_service_name = var.lb_service_name
  address = openstack_networking_floatingip_v2.fip_association.address
}
*/