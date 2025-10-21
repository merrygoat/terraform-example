#################
### SSO Roles ###
#################

data "aws_iam_roles" "admin_sso_role" {
  name_regex  = "AWSReservedSSO_AWSAdministratorAccess_*"
  path_prefix = "/aws-reserved/sso.amazonaws.com/"
}


#################
### IAM Roles ###
#################

resource "aws_iam_role" "web_ec2_role" {
  name = "Web_EC2_Role"
  assume_role_policy = templatefile("json/iam/assume_role.json.tftpl", {
    account_id = var.account_id
    service    = "ec2"
  })

  tags = {
    ENVNAME = "${var.envname}"
    Name    = "Web_EC2_Role"
  }
}

resource "aws_iam_instance_profile" "web_ec2_role_profile" {
  name = "web_ec2_role_profile"
  role = aws_iam_role.web_ec2_role.name
}
