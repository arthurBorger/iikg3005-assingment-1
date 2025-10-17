# Assignment 1
This project is part the mandatory assignment 1 in *Infrastructure as Code* (IIKG3005).  
# Stacks
This project uses stacks, the reason for this was to make it simpler for the user to make changes to the different stacks and to embrace loose coupling. This enables the `network`, `frontend` and `database` to be initialized indepentedently, to some extent. Both the `frontend` and `database` of the application are dependent on the `network` stack. 
# Modules
This project uses modules, which have been done for a few reasons. "Do not repeat yourself" (DRY) makes the code more modular since we do not have to repeat code. Abstraction lets us hide complexity, which improves readbility, makes ur code less error prone, improves reusability and maintainability. Overall, this approach should make the project more consistent, scalable, and easier to manage.

## keypair
Generates a keypair to be used within project.

## loadbalancer
Configures a load balancer, which distributes incoming HTTP traffic on port 8080 across a virtual machine.

## persistent_storage
Configures a persistent storage using openstack block storage.

## storage_container
Configures a storage container using `openstack_objectstorage_container_v1`. 

## vm
A module for configuring a virtual machine. Here you can enable volumes for the vm and enable load balancing for the virtual machine to use.

# Prerequisits
To make running the application simpler, you shold ensure that you have `make` installed.

# Running the program 

Ensure that you have a `terraform.tfvar` placed in the `backend/stacks/network`. It should look similar to this:

```
# Public network UUID for floating IPs
network_id = 
# Internal network name
network_name = "virtual_network_assignment1"
# Router name
router_name = "tfnetwork_router01"
# Subnet configuration
subnet_config = {
    subnet10 = {
      cidr = "10.0.10.0/24"
      dns  = ["8.8.8.8", "1.1.1.1"]
    }
    subnet20 = {
        cidr = "10.0.20.0/24"
    }
    subnet30 = {
        cidr = "10.0.30.0/24"}
}
```

Run:
```
make init-all
make plan-all
make apply-all
```


## Avaiable `make` commands
### Network stack
- `make init-network` – Initialize Terraform in the network stack.
- `make apply-network` – Apply Terraform configuration for the network (uses `terraform.tfvars`).
- `make plan-network` – Show execution plan for the network (uses `terraform.tfvars`).
- `make destroy-network` – Destroy all network resources (uses `terraform.tfvars`).
- `make validate-network` – Validate the network Terraform configuration.

### Frontend stack
- `make init-frontend` – Initialize Terraform in the frontend stack.
- `make apply-frontend` – Apply Terraform configuration for the frontend.
- `make plan-frontend` – Show execution plan for the frontend.
- `make destroy-frontend` – Destroy all frontend resources.
- `make validate-frontend` – Validate the frontend Terraform configuration.

### Database stack
- `make init-database` – Initialize Terraform in the database stack.
- `make apply-database` – Apply Terraform configuration for the database.
- `make plan-database` – Show execution plan for the database.
- `make destroy-database` – Destroy all database resources.
- `make validate-database` – Validate the database Terraform configuration.

### All stacks
- `make init-all` – Initialize Terraform in all stacks (network, frontend, database).
- `make plan-all` – Plan changes for all stacks (applies plan + apply to the network first).
- `make apply-all` – Apply Terraform configuration for all stacks.
- `make destroy-all` – Destroy all resources (frontend → database → network).
- `make validate-all` – Validate Terraform configuration for all stacks.

# Terraform
"Terraform is an infrastructure as code tool that lets you build, change, and version infrastructure safely and efficiently. This includes low-level components like compute instances, storage, and networking, as well as high-level components like DNS entries and SaaS features." [Terraform docs](https://developer.hashicorp.com/terraform/docs)

The core Terraform wokflow consists of three main steps:
    - Initialize prepares your workspace so Terraform can apply your configuration.
    - Plan allows you to preview the changes Terraform will make before you apply them.
    - Apply makes the changes defined by your plan to create, update, or destroy resources.
[Terraform docs](https://developer.hashicorp.com/terraform/docs)

## Terraform init
By running ```terraform init```, Terraform configures the backend, install all providers and modules referred to in your configuration and creates a version lock file if none is already present.

## Terraform plan
By running ```terraform plan```, Terraform creates an execution plan, which lets you preview the changes that Terraform plans to make to the infrastructure
    - It reads the current state of any already-existing remote objects to make sure that the Terraform state is up-to-date.
    - It compares the current configuratuin to the prior states, and notes the differences
    - It proposes a set of change actions that should, if applied, make the remote objects match the configuration.

[Terraform docs](https://developer.hashicorp.com/terraform/cli/commands/plan)

## Terraform apply
By running ```terraform apply```, it applies the changes in your plan.

## Terraform destroy
The ```terraform``` destroy command deprovisions all objects managed by a Terraform configuration.

# Not functiong parts of the program
Due to technical difficulties the load balancer is not being properly applied as it should and shows an `error` in openstack.
