variable "image_id" {
  type        = string
  description = <<EOT
The image ID to use when creating the resource.
Defaults to "Kali Linux 2023.3 xfce amd64" image.
Override if you need another image.
EOT
  default = "76349b6b-77f7-4093-bfe9-dc0d6912c9d4"
}

variable "flavor_name" {
  type        = string
  description = <<EOT
  flavor is basically a template that defines the compute, 
  memory, and storage capacity of a virtual machine (instance).
  EOT
  default = "sx3.8c32r"
}

variable "name" {
  description = "Name of the VM"
  type        = string
  default     = "basic"
}

variable "network_id" {
  description = "ID of the network to attach the VM to"
  type        = string
  default     = ""
}

variable "security_group_ids" {
  description = "List of security group IDs to attach to the VM"
  type        = list(string)
  default     = []
}

variable "subnet_id" {
  description = "ID of the subnet to attach the VM to"
  type        = string
}

variable "keypair_name" {
  description = "Name of the keypair to use for the VM"
  type        = string
  default     = "my-keypair" 
}

variable "cloudinit" {
  description = "Cloud-init configuration for the VM"
  type        = string
  default     = ""
}

variable "enable_volume" {
  description = "Enable volume attachment"
  type        = bool
  default     = false
}

variable "enable_lb" {
  description = "Enable load balancing"
  type = bool
  default = false
}

variable "lb_service_name" {
  description = "Name of the service to be put behind lb"
}

variable "subnet_name" {
  description = "The name or key of the subnet"
  type = string
  default = "subnet10"
}