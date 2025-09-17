# modules/keypair/variables.tf
variable "name" {
  description = "Name of the keypair"
  type        = string
  default     = "my-keypair"
}

variable "public_key_location" {
  description = "Location of the public key file"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}