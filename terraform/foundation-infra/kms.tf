resource "aws_ebs_encryption_by_default" "aws_ebs_encryption_by_default" {
  enabled = true
}

resource "aws_ebs_default_kms_key" "ec2_default_kms_key" {
  key_arn = aws_kms_key.ec2_kms_key.arn
}

###################
### EC2 KMS Key ###
###################

resource "aws_kms_key_policy" "ec2_kms_key_policy" {
  key_id = aws_kms_key.ec2_kms_key.id
  policy = templatefile("json/kms/ec2_kms.json.tftpl", {
    region                                = var.region
    account_id                            = var.account_id
    admin_sso_role_arn                    = join("", data.aws_iam_roles.admin_sso_role.arns)
    web_ec2_role_arn                      = aws_iam_role.web_ec2_role.arn
  })
}

resource "aws_kms_key" "ec2_kms_key" {
  enable_key_rotation = true

  tags = {
    ENVNAME = "${var.envname}"
    Name    = "${var.envname}_ec2_kms_key"
  }
}

resource "aws_kms_alias" "ec2_kms_key_alias" {
  name          = "alias/${var.envname}_EC2_KMS"
  target_key_id = aws_kms_key.ec2_kms_key.key_id
}
