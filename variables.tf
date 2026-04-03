# Variable for AMI ID of EC2
variable "ami_id" {
    type = string
    description = "AMI ID for EC2"
    default = "ami-07062e2a343acc423"
}

# Variable for Instance Type of EC2
variable "instance_type" {
    type = string
    description = "Instance Type for EC2"
    default = "t3.micro"
}

# Variable for Dynamo DB Table name
variable "dynamodb_name" {
    type = string
    description = "Dynamo DB Table Name"
    default = "terraform-dynamodb-table"
}