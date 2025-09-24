# The flavor of the load balancer
variable "loadbalancer_flavor" {
  type        = string
  description = "Flavor of the load balancer"
  default     = "Regular"
}

variable "security_group_rule_id" {
  type        = string
  description = "The id of the security group"
}

variable "subnet_id" {
  type = string
  description = "The subnet where the load balancer should be placed within"
}

variable "enable" {
  type = bool
  description = "Indicating if the load balancer be enabled"
  default = false
}

variable "lb_service_name" {
  type = string
  description = "The serivce to be put behind the load balancer" 
}