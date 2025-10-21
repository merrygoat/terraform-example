resource "aws_instance" "web_instance" {
  ami                         = data.aws_ami.web_instance_ami.id
  instance_type               = var.web_instance_type
  availability_zone           = var.availability_zones[0]
  iam_instance_profile        = data.terraform_remote_state.foundation_infra.outputs.web_ec2_role_profile_name
  user_data_replace_on_change = true

  user_data = templatefile("userdata/${var.envtype}_web_userdata.tftpl", {
    web_volume_tag        = aws_ebs_volume.web_ebs_volume.tags_all["Name"]
    proxy_hostname        = aws_vpc_endpoint.zone_1_proxy_endpoint.dns_entry[0]["dns_name"]
    proxy_port            = 3128
    role                  = "${var.envname}_${var.envtype}_web_instance"
    maintenance_topic_arn = data.terraform_remote_state.foundation_infra.outputs.maintenance_alerts_sns_topic_arn
  })

  network_interface {
    network_interface_id = aws_network_interface.web_instance_eni.id
    device_index         = 0
  }

  root_block_device {
    volume_size           = var.web_instance_root_volume_size
    volume_type           = "gp3"
    delete_on_termination = true
    encrypted             = true
    kms_key_id            = "arn:aws:kms:${var.region}:${var.account_id}:key/${data.terraform_remote_state.foundation_infra.outputs.ec2_kms_key_id}"

    tags = {
      ENVNAME  = "${var.envname}"
      ENVTYPE  = "${var.envtype}"
      Name     = "${var.envname}_${var.envtype}_web_root_volume"
      Snapshot = "true"
    }
  }

  metadata_options {
    http_tokens = "required"
  }

  depends_on = [aws_instance.db_instance]

  tags = {
    ENVNAME = "${var.envname}"
    ENVTYPE = "${var.envtype}"
    Name    = "${var.envname}_${var.envtype}_web_instance"
  }
}

