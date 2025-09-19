variable "name" {
  description = "Name of the volume"
  type        = string
  default     = "volume_attachment"
}

variable "size" {
  description = "Size of the volume in GB"
  type        = number
  default     = 1
}