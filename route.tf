resource "aws_route_table" "demofunctionPublicRoute" {
  vpc_id = aws_vpc.demofunctionVPC.id
  tags = {
    Name = "${var.vpc_name}-Public-Route"
  }
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.demofunctionIGW.id
  }
  depends_on = [aws_subnet.demofunctionPrivateSubNet]
}

resource "aws_route_table_association" "demofunctionPublicRouteassociation" {
  count          = length(var.Public_Subnet_CIDR)
  route_table_id = aws_route_table.demofunctionPublicRoute.id
  subnet_id      = element(aws_subnet.demofunctionPublicSubNet.*.id, count.index)
  depends_on     = [aws_route_table.demofunctionPublicRoute]
}

resource "aws_route_table" "demofunctionPrivateRoute" {
  vpc_id = aws_vpc.demofunctionVPC.id
  tags = {
    Name = "${var.vpc_name}-Private-Route"
  }
  depends_on = [aws_route_table_association.demofunctionPublicRouteassociation]
}

resource "aws_route_table_association" "demofunctionPrivateRouteassociation" {
  count          = length(var.Private_Subnet_CIDR)
  route_table_id = aws_route_table.demofunctionPrivateRoute.id
  subnet_id      = element(aws_subnet.demofunctionPrivateSubNet.*.id, count.index)
  depends_on     = [aws_route_table.demofunctionPrivateRoute]
}
