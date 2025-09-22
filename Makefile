.PHONY: init-all plan-all apply-all destroy-all

# Directory of this Makefile (repo root if Makefile is there)
TFVARS       := terraform.tfvars
NETWORK  := ./backend/stacks/network
FRONTEND := ./backend/stacks/frontend
DATABASE := ./backend/stacks/database
LOADBALANCER := ./backend/stacks/loadbalancer

# Local terraform stacks
# Network stack
init-network:
	terraform -chdir=$(NETWORK) init
apply-network:
	terraform -chdir=$(NETWORK) apply -var-file=$(TFVARS)
plan-network:
	terraform -chdir=$(NETWORK) plan -var-file=$(TFVARS)
destroy-network:
	terraform -chdir=$(NETWORK) destroy -var-file=$(TFVARS)
validate-network:
	terraform -chdir=$(NETWORK) validate
# Frontend stack
init-frontend:
	terraform -chdir=$(FRONTEND) init
apply-frontend:
	terraform -chdir=$(FRONTEND) apply
plan-frontend:
	terraform -chdir=$(FRONTEND) plan
destroy-frontend:
	terraform -chdir=$(FRONTEND) destroy
validate-frontend:
	terraform -chdir=$(FRONTEND) validate

# Database stack
init-database:
	terraform -chdir=$(DATABASE) init
apply-database:
	terraform -chdir=$(DATABASE) apply
plan-database:
	terraform -chdir=$(DATABASE) plan
destroy-database:
	terraform -chdir=$(DATABASE) destroy
validate-database:
	terraform -chdir=$(DATABASE) validate

# Load balancer stack
init-loadbalancer:
	terraform -chdir=$(LOADBALANCER) init
plan-loadbalancer:
	terraform -chdir=$(LOADBALANCER) plan
apply-loadbalancer:
	terraform -chdir=$(LOADBALANCER) apply
destroy-loadbalancer:
	terraform -chdir=$(LOADBALANCER) destroy
validate-loadbalancer:
	terraform -chdir=$(LOADBALANCER) validate
# All terraform stacks
init-all:
	terraform -chdir=$(NETWORK) init
	terraform -chdir=$(FRONTEND) init
	terraform -chdir=$(DATABASE) init
	terraform -chdir=$(LOADBALANCER) init
plan-all:

	echo "By running this command, you will apply changes to the network stack!"
	@read -p "Are you sure you want to continue? (y/n) " ans; \
	if [ "$$ans" != "y" ]; then \
	  echo "Aborting..."; \
	  exit 1; \
	fi;

	terraform -chdir=$(NETWORK) plan -var-file=$(TFVARS)
	terraform -chdir=$(NETWORK) apply -var-file=$(TFVARS)
	terraform -chdir=$(FRONTEND) plan
	terraform -chdir=$(DATABASE) plan
	terraform -chdir=$(LOADBALANCER) plan

apply-all:
	terraform -chdir=$(NETWORK) apply -var-file=$(TFVARS)
	terraform -chdir=$(FRONTEND) apply
	terraform -chdir=$(DATABASE) apply
	terraform -chdir=$(LOADBALANCER) apply

destroy-all:
	terraform -chdir=$(FRONTEND) destroy
	terraform -chdir=$(NETWORK) destroy -var-file=$(TFVARS)
	terraform -chdir=$(DATABASE) destroy
	terraform -chdir=$(LOADBALANCER) destroy

validate-all:
	terraform -chdir=$(FRONTEND) validate
	terraform -chdir=$(NETWORK) validate
	terraform -chdir=$(DATABASE) validate
	terraform -chdir=$(LOADBALANCER) validate