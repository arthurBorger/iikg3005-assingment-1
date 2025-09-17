# Keypair
resource "openstack_compute_keypair_v2" "localKey" {
  name = var.name
  public_key  = file(var.public_key_location)
}
