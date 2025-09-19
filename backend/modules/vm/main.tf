# Associate the floating IP to the instance
resource "openstack_networking_floatingip_associate_v2" "fip_association" {
  floating_ip = var.floating_ip
  port_id     = openstack_compute_instance_v2.vm.network[0].port    
}

# Port on your internal network (attach SGs here)
resource "openstack_networking_port_v2" "vm_port" {
  network_id = var.network_id
  security_group_ids = var.security_group_ids
  fixed_ip {
    subnet_id = var.subnet_id
  }
}

resource "openstack_compute_instance_v2" "vm" {
  name            = var.name
  image_id = var.image_id
  flavor_name = var.flavor_name
  key_pair = var.keypair_name
  #security_groups = var.security_group_ids
  network {
    port = openstack_networking_port_v2.vm_port.id
  }
  user_data = var.cloudinit
}

