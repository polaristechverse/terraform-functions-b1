resource "aws_vpc" "demofunctionVPC" {
  cidr_block           = "192.168.0.0/16"
  enable_dns_hostnames = true
  tags = {
    "Name" = var.vpc_name
  }
}

resource "aws_internet_gateway" "demofunctionIGW" {
  vpc_id = aws_vpc.demofunctionVPC.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
  depends_on = [aws_vpc.demofunctionVPC]
}