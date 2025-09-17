module "keypair" {
  source = "../../modules/keypair"
  name = "my-keypair"
  public_key_location = "~/.ssh/id_rsa.pub"
}


module "security_group" {
  source      = "../../modules/security_group"
  name        = "ssh"
  description = "Allow SSH"
  port        = 22
}

module "virtual_machine" {
  source      = "../../modules/vm"
  network_id = data.terraform_remote_state.network.outputs.tfnetwork_internal_id
  security_group_ids = [module.security_group.id]
  subnet_id = element(values(data.terraform_remote_state.network.outputs.subnets)[*].id, 0)
  keypair_name = module.keypair.name
  floating_ip = data.terraform_remote_state.network.outputs.fip_address
}