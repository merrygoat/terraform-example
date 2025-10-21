export AWS_DEFAULT_REGION=eu-west-2

default:
	if packer build example_image.pkr.hcl; then \
		echo "\nWeb AMI build succeeded!\n"; \
	else \
		$(MAKE) ami_fail; \
	fi


ami_fail:
	@echo "\n\
*******************************************************\n\
*** AMI build failed, see above output for errors. ***\n\
*******************************************************\n"
