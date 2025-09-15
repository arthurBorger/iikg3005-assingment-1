# Subnet configuration
variable "subnet_config" {
  description = "Subnets keyed by name, each with CIDR and optional DNS"
  type = map(object({
    cidr = string
    dns  = optional(list(string), [])
  }))
}

# External network ID for floating IPs
variable "network_id" {
  type        = string
  description = "External/public network UUID for floating IPs"
}

# The name of the network
variable "network_name" {
  type        = string
  description = "Name of the internal network"
}

# The name of the router
variable "router_name" {
  type        = string
  description = "Name of the router"
}