.PHONY: init-all plan-all apply-all destroy-all

# Directory of this Makefile (repo root if Makefile is there)
TFVARS       := terraform.tfvars
NETWORK  := ./backend/stacks/network
FRONTEND := ./backend/stacks/frontend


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