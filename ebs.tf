resource "aws_ebs_volume" "demofunctionebs" {
  count             = var.env == "Dev" ? 1 : 2
  size              = 2
  availability_zone = element(var.az, count.index)
  tags = {
    Name = "${var.vpc_name}-EBS-${count.index + 1}"
  }
  depends_on = [aws_instance.demofunctionec2]

}
