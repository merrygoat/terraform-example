export AWS_DEFAULT_REGION=eu-west-2

ENVNAME = ENVNAME

init:
	rm -rf .terraform
	terraform init

plan:
	terraform plan -var-file="tfvars/$(ENVNAME).tfvars"

plan-destroy:
	terraform plan -destroy -var-file="tfvars/$(ENVNAME).tfvars"

apply:
	terraform apply -var-file="tfvars/$(ENVNAME).tfvars"

destroy:
	terraform destroy -var-file="tfvars/$(ENVNAME).tfvars"
