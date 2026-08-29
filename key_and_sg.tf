# Single shared Key Pair + Security Group used by every environment's instances

resource "aws_key_pair" "terra-key" {
  key_name   = "terra-key"
  public_key = file(var.public_key_path)
}

resource "aws_default_vpc" "default" {}

resource "aws_security_group" "my-sg" {
  name        = "allow-ports"
  description = "Security group for Terraform-managed EC2 instances"
  vpc_id      = aws_default_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "All outgoing traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
