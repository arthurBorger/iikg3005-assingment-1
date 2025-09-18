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