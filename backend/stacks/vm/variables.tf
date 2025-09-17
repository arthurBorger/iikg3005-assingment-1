# VM configuration
# Image ID for the VM
variable "image_id" {
  type        = string
  description = "value for the image id"
  default = "e0fe71bb-8084-46d6-a50e-7fc18e2d370e"
}

# Flavor name for the VM
variable "flavor_name" {
  type        = string
  description = "the name of the flavor that the VM will use"
  default = "sx3.8c32r"
}

variable "name" {
  description = "Name of the VM"
  type        = string
  default     = "basic"
  
}
