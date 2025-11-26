resource "aws_subnet" "demofunctionPublicSubNet" {
  count                   = length(var.Public_Subnet_CIDR)
  vpc_id                  = aws_vpc.demofunctionVPC.id
  cidr_block              = element(var.Public_Subnet_CIDR, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-Public-Subnet-${count.index + 1}"
  }
  depends_on = [aws_internet_gateway.demofunctionIGW]
}
resource "aws_subnet" "demofunctionPrivateSubNet" {
  count             = length(var.Private_Subnet_CIDR)
  vpc_id            = aws_vpc.demofunctionVPC.id
  cidr_block        = element(var.Private_Subnet_CIDR, count.index)
  availability_zone = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-Private-Subnet-${count.index + 1}"
  }
  depends_on = [aws_subnet.demofunctionPublicSubNet]
}