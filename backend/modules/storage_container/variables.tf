variable "name" {
  description = "Name of the storage container"
  type        = string
  default     = "my-container"
}
variable "content_type" {
  description = "Content type of the storage container"
  type        = string
  default     = "application/json"
  
}