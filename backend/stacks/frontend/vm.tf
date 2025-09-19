module "keypair" {
  source = "../../modules/keypair"
  name = "my-keypair"
  public_key_location = "~/.ssh/id_rsa.pub"
}


module "ssh_security_group" {
  source      = "../../modules/security_group"
  name        = "ssh"
  description = "Allow SSH"
  port_range_min = 22
  port_range_max = 22
}

module "http_security_group" {
  source      = "../../modules/security_group"
  name        = "ssh"
  description = "Allow SSH"
  port_range_min = 80
  port_range_max = 80
}
data "cloudinit_config" "setup" {
  gzip          = false
  base64_encode = false
  part {
    filename     = "cloud-config.yaml"
    content_type = "text/cloud-config"

    content = file("${path.module}/cloud-config.yaml")
  }
}

module "virtual_machine" {
  cloudinit = data.cloudinit_config.setup.rendered
  source      = "../../modules/vm"
  image_id = "c06c729c-ffe7-4ee5-8b4e-3ff4dff22809"
  network_id =  data.terraform_remote_state.network.outputs.tfnetwork_internal_id
  security_group_ids = [module.ssh_security_group.id, module.http_security_group.id]
  subnet_id = element(values(data.terraform_remote_state.network.outputs.subnets)[*].id, 0)
  keypair_name = module.keypair.name
  floating_ip = data.terraform_remote_state.network.outputs.fip_address
}

module "frontend_volume" {
  source = "../../modules/persistent_storage"
  name   = "frontend_volume"
  size   = 1
}

/*
resource "openstack_compute_instance_v2" "instance_with_volume" {
  name            = "instance_with_volume"
  security_groups = [module.ssh_security_group.id, module.http_security_group.id]
}
*/


resource "openstack_compute_volume_attach_v2" "volume_attachment" {
  instance_id = module.virtual_machine.id
  volume_id   = module.frontend_volume.id
}