# modules/security_group/variables.tf
variable "name" {
  description = "Name of the security group"
  type        = string
  default     = "ssh"
}

variable "description" {
  description = "Description of the security group"
  type        = string
  default     = "Allow SSH access"
}

variable "port_range_min" {
  description = "Port to open, minimum"
  type        = number
  default     = 22
}

variable "port_range_max" {
  description = "Port to open, maximum"
  type        = number
  default     = 80
}