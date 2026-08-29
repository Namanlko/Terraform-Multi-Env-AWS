# AWS EC2 Instance(s) for this environment
resource "aws_instance" "my-instance" {
  count           = var.instance-count
  ami             = var.ami-id
  instance_type   = var.instance-type
  key_name        = var.key-name
  security_groups = var.security-groups

  tags = {
    Name = "${var.my-env}-terra-server-${count.index + 1}"
  }
}
