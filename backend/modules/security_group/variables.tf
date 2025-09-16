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

variable "port" {
  description = "Port to open"
  type        = number
  default     = 22
}