terraform {
  required_version = ">= 0.14.0"

  backend "http" {
    address        = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_vm"
    lock_address   = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_vm/lock"
    unlock_address = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_vm/lock"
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

# Get outputs from the network stack
data "terraform_remote_state" "network" {
  backend = "http"
  config = {
    address  = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_network"
    username = "arthurbt"
  }
}