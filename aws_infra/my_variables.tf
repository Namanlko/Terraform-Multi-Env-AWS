variable "my-env" {
  description = "Environment name prefix (dev / stg / prd)"
  type        = string
}

variable "ami-id" {
  description = "AMI ID for the EC2 instance(s)"
  type        = string
}

variable "instance-type" {
  description = "Instance type for the EC2 instance(s)"
  type        = string
}

variable "instance-count" {
  description = "Number of EC2 instances to create in this environment"
  type        = number
}

variable "key-name" {
  description = "Name of the AWS key pair to attach to each instance"
  type        = string
}

variable "security-groups" {
  description = "List of security group names to attach to each instance"
  type        = list(string)
}
