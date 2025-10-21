resource "aws_network_interface" "web_instance_eni" {
  subnet_id = data.terraform_remote_state.foundation_infra.outputs.zone_1_private_subnet_id

  lifecycle {
    prevent_destroy = true
  }

  tags = {
    ENVNAME = "${var.envname}"
    ENVTYPE = "${var.envtype}"
    Name    = "${var.envname}_${var.envtype}_web_instance_eni"
  }
}
