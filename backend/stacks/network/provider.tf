terraform {
  required_version = ">= 0.14.0"

  backend "http" {
    address        = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_network"
    lock_address   = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_network/lock"
    unlock_address = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_network/lock"
    username       = "arthurbt"
    lock_method    = "POST"
    unlock_method  = "DELETE"
    retry_wait_min = "5"
  }

  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 3"
    }
  }
}

# Configure the OpenStack Provider
provider "openstack" {
}