# Keypair
resource "openstack_compute_keypair_v2" "localKey" {
  name = "my-keypair"
  public_key  = file("~/.ssh/id_rsa.pub")
}

module "ssh_sg" {
  source      = "../../modules/security_group"
  name        = "ssh"
  description = "Allow SSH"
  port        = 22
}

# Associate the floating IP to the instance
resource "openstack_networking_floatingip_associate_v2" "fip_association" {
    floating_ip = data.terraform_remote_state.network.outputs.fip_address
    port_id     = openstack_compute_instance_v2.basic.network[0].port    
}

# Port on your internal network (attach SGs here)
resource "openstack_networking_port_v2" "vm_port" {
  network_id         = data.terraform_remote_state.network.outputs.tfnetwork_internal_id
  security_group_ids = [openstack_networking_secgroup_v2.ssh.id]

  fixed_ip {
    subnet_id = element(values(data.terraform_remote_state.network.outputs.subnets)[*].id, 0)
  }
}

# Rocky Linux 8.10 x86_64
resource "openstack_compute_instance_v2" "basic" {
  name            = "basic"
  image_id = var.image_id
  flavor_name = var.flavor_name
  key_pair        = openstack_compute_keypair_v2.localKey.name
  security_groups = [openstack_networking_secgroup_v2.ssh.name, "default"]
  network {
    port = openstack_networking_port_v2.vm_port.id
  }
}
