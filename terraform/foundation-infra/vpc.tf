##################
### Zone 1 VPC ###
##################

resource "aws_vpc" "main_vpc" {
  cidr_block = "10.0.0.0/24"
  instance_tenancy     = "default"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    ENVNAME = "${var.envname}"
    Name    = "${var.envname}_zone_1_vpc"
  }
}

resource "aws_internet_gateway" "internet_gateway" {
  vpc_id = aws_vpc.main_vpc.id
}