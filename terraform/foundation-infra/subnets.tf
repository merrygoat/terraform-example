resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.main_vpc.id
  cidr_block              = aws_vpc.main_vpc.cidr_block
  availability_zone       = var.availability_zones[0]
  map_public_ip_on_launch = true

  tags = {
    ENVNAME = "${var.envname}"
    Name    = "${var.envname}_public_subnet"
  }
}
