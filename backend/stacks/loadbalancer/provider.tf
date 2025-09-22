terraform {
  required_version = ">= 0.14.0"

  backend "http" {
    address        = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_loadbalancer"
    lock_address   = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_loadbalancer/lock"
    unlock_address = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_loadbalancer/lock"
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
data "terraform_remote_state" "network" {
  backend = "http"
  config = {
    address  = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_network"
    username = "arthurbt"
  }
}

data "terraform_remote_state" "frontend" {
  backend = "http"
  config = {
    address  = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_frontend"
    username = "arthurbt"
  }
}

data "terraform_remote_state" "database" {
  backend = "http"
  config = {
    address  = "https://gitlab.stud.idi.ntnu.no/api/v4/projects/30922/terraform/state/backend_database"
    username = "arthurbt"
  }
}