region              = "us-east-1"
vpc_name            = "Dev-VPC"
Public_Subnet_CIDR  = ["192.168.1.0/24", "192.168.2.0/24", "192.168.3.0/24"]
Private_Subnet_CIDR = ["192.168.10.0/24", "192.168.20.0/24", "192.168.30.0/24"]
az                  = ["us-east-1a", "us-east-1b", "us-east-1c"]
ami = {
  "us-east-1"  = "ami-0ecb62995f68bb549"
  "ap-south-1" = "ami-087d1c9a513324697"
}
instance_type = "t2.micro"
key_name      = "DEFAULT_LAPTOP_KEY"
env           = "Dev"
