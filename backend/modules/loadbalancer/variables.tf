# The flavor of the load balancer
variable "loadbalancer_flavor" {
  type        = string
  description = "Flavor of the load balancer"
  default     = "Regular"
}