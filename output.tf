output "Public_Subnet_ID" {
  value = aws_subnet.demofunctionPublicSubNet.*.id
}
output "Public_Subnet_ID_1" {
  value = aws_subnet.demofunctionPublicSubNet.0.id
}

output "Public_Subnet_ID_2" {
  value = aws_subnet.demofunctionPublicSubNet.1.id
}
output "Public_Subnet_ID_3" {
  value = aws_subnet.demofunctionPublicSubNet.2.id
}

output "public_ip" {
  value = aws_instance.demofunctionec2.*.public_ip
}
