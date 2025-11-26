resource "aws_volume_attachment" "demofunctionebsattach" {
  count       = var.env == "Dev" ? 1 : 2
  volume_id   = element(aws_ebs_volume.demofunctionebs.*.id, count.index)
  instance_id = element(aws_instance.demofunctionec2.*.id, count.index)
  device_name = "/dev/sdh"

}
