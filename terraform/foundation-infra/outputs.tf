output "main_vpc_id" {
  value = aws_vpc.main_vpc.id
}

output "ec2_kms_key_id" {
  value = aws_kms_key.ec2_kms_key.id
}

output "web_ec2_role_name" {
  value = aws_iam_role.web_ec2_role.name
}

output "web_ec2_role_profile_name" {
  value = aws_iam_instance_profile.web_ec2_role_profile.name
}
