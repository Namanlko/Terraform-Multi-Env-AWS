variable "my-env" {
    description = "This is the environment for my Infra."
    type = string
}

variable "ami-id" {
    description = "This is the AMI ID for EC2."
    type = string
}

variable "instance-type" {
    description = "This is the Instance Type for EC2."
    type = string
}

variable "instance-count" {
    description = "This is the count of Instance for EC2."
    type = number
}