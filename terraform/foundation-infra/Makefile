export AWS_DEFAULT_REGION=eu-west-2

ENVNAME = ENVNAME

init:
    rm -rf .terraform
	terraform init \
		-backend-config="bucket=$(ENVNAME)-terraform-remote-state" \
		-backend-config="key=foundation-infra/$(ENVNAME).tfstate" \
		-backend-config="dynamodb_table=$(ENVNAME)_terraform_state_lock" \
		-backend-config="region=${AWS_DEFAULT_REGION}"

plan:
	terraform plan -var-file="tfvars/$(ENVNAME).tfvars"

plan-destroy:
	terraform plan -destroy -var-file="tfvars/$(ENVNAME).tfvars"

apply:
	terraform apply -var-file="tfvars/$(ENVNAME).tfvars"

destroy:
	terraform destroy -var-file="tfvars/$(ENVNAME).tfvars"
