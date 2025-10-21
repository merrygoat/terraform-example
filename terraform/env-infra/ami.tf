data "aws_ami" "web_instance_ami" {
  most_recent = true
  owners      = [var.account_id]

  filter {
    name   = "name"
    values = ["${var.envname}-web-ami-*"]
  }
}
