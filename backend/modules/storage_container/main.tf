resource "openstack_objectstorage_container_v1" "container" {
  name   = var.name
  content_type = var.content_type
  versioning   = true
}