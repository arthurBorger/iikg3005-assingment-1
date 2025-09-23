variable "name" {
  description = "Name of the security group"
  type        = string
}

variable "description" {
  description = "Description of the security group"
  type        = string
}

variable "port_range_min" {
  description = "Port to open, minimum"
  type        = number
}

variable "port_range_max" {
  description = "Port to open, maximum"
  type        = number
}