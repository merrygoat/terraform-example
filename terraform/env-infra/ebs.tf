resource "aws_ebs_volume" "web_ebs_volume" {
  availability_zone = var.availability_zones[0]
  size              = var.web_ebs_volume_size
  type              = "gp3"
  encrypted         = true
  kms_key_id        = "arn:aws:kms:${var.region}:${var.account_id}:key/${data.terraform_remote_state.foundation_infra.outputs.ec2_kms_key_id}"

  lifecycle {
    prevent_destroy = true
  }

  tags = {
    ENVNAME  = "${var.envname}"
    ENVTYPE  = "${var.envtype}"
    Name     = "${var.envname}_${var.envtype}_web_ebs_volume"
    Snapshot = "true"
  }
}
