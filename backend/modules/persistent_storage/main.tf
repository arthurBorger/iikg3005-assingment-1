resource "openstack_blockstorage_volume_v3" "vm_volume" {
  name        = var.name
  description = "Persistent storage volume for the VM"
  size        = var.size
}

/*
resource "openstack_compute_instance_v2" "instance_with_volume" {
  name            = "instance_with_volume"
  security_groups = [var.security_group]
}

resource "openstack_compute_volume_attach_v2" "volume_attachment" {
  instance_id = openstack_compute_instance_v2.instance_with_volume.id
  volume_id   = openstack_blockstorage_volume_v3.vm_volume.id
}
*/