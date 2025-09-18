# SSH security group rule
resource "openstack_networking_secgroup_v2" "ssh" {
  name        = var.name
  description = var.description
}

# Security group rule for SSH
resource "openstack_networking_secgroup_rule_v2" "security_group_rule" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = var.port_range_min
  port_range_max    = var.port_range_max
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.ssh.id
}