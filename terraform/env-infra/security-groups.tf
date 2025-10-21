#################################
### Zone 1 EC2 Security Group ###
#################################

resource "aws_network_interface_sg_attachment" "web_instance_security_group_attachment" {
  security_group_id    = aws_security_group.web_instance_security_group.id
  network_interface_id = aws_network_interface.web_instance_eni.id
}

resource "aws_security_group" "web_instance_security_group" {
  name        = "${var.envname}_${var.envtype}_web_instance_group"
  description = "${var.envname} ${var.envtype} Web Instance Group"
  vpc_id      = data.terraform_remote_state.foundation_infra.outputs.zone_1_vpc_id

  tags = {
    ENVNAME = "${var.envname}"
    ENVTYPE = "${var.envtype}"
    Name    = "${var.envname}_${var.envtype}_web_instance_security_group"
  }
}

###########
# Ingress #
###########

resource "aws_security_group_rule" "campus_web_instance_https_ingress" {
  security_group_id = aws_security_group.web_instance_security_group.id
  description       = "Campus HTTPS"
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  prefix_list_ids   = var.on_campus_prefix_list
}

##########
# Egress #
##########

resource "aws_security_group_rule" "web_instance_to_db_instance_ssh_egress" {
  security_group_id = aws_security_group.web_instance_security_group.id
  description       = "DB SSH"
  type              = "egress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["${data.aws_network_interface.db_instance_eni.private_ip}/32"]
}
