# AWS EC2 Instance
resource "aws_instance" "my-instance"{
    count = var.instance-count
    ami = var.ami-id
    instance_type = var.instance-type
    tags = {
        Name = "${var.my-env}-terra-server"
    }
}