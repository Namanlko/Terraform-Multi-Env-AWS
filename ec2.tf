# EC2 Key Pair
resource "aws_key_pair" "terra-key" {
  key_name   = "terra-key"
  public_key = file("${path.module}/terra-key.pub")
}

# AWS Default VPC
resource "aws_default_vpc" "default" {   
}

# Security Group
resource "aws_security_group" "my-sg" {
    name = "Allow Ports"
    description = "This Security group is to open ports for EC2 Instance"
    vpc_id = aws_default_vpc.default.id # Interpolation

    # Incomming
    ingress{
        description = "SSH Port"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    # Outgoing
    egress{
        description = "Outgoing Traffic"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

# AWS EC2 Instance
resource "aws_instance" "my-instance"{
    ami = var.ami_id
    instance_type = var.instance_type
    key_name = aws_key_pair.terra-key.key_name
    security_groups = [aws_security_group.my-sg.name]
    tags = {
        Name = "Terra-Server"
    }
}