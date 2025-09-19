.PHONY: init-all plan-all apply-all destroy-all

# Directory of this Makefile (repo root if Makefile is there)
TFVARS       := terraform.tfvars
NETWORK  := ./backend/stacks/network
FRONTEND := ./backend/stacks/frontend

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
# Frontend stack
init-frontend:
	terraform -chdir=$(FRONTEND) init

apply-frontend:
	terraform -chdir=$(FRONTEND) apply

plan-frontend:
	terraform -chdir=$(FRONTEND) plan

destroy-frontend:
	terraform -chdir=$(FRONTEND) destroy

# All terraform stacks
init-all:
	terraform -chdir=$(NETWORK) init
	terraform -chdir=$(FRONTEND) init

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

apply-all:
	terraform -chdir=$(NETWORK) apply -var-file=$(TFVARS)
	terraform -chdir=$(FRONTEND) apply

destroy-all:
	terraform -chdir=$(FRONTEND) destroy
	terraform -chdir=$(NETWORK) destroy -var-file=$(TFVARS)

validate-all:
	terraform -chdir=$(FRONTEND) validate
	terraform -chdir=$(NETWORK) validate