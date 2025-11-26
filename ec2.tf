resource "aws_instance" "demofunctionec2" {
  count                  = var.env == "Dev" ? 1 : 2
  ami                    = lookup(var.ami, var.region)
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = element(aws_subnet.demofunctionPublicSubNet.*.id, count.index)
  vpc_security_group_ids = [aws_security_group.demofunctionSecurity.id]
  tags = {
    "Name" = "${var.vpc_name}-Web-Server-${count.index + 1}"
    "Env"  = var.env
  }
  associate_public_ip_address = true
  private_ip                  = "192.168.1.200"
  lifecycle {
    create_before_destroy = true
    ignore_changes        = [tags]
  }
}
