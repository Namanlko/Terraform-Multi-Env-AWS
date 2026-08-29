# Root-level variables shared across all environments

variable "ami_id" {
  type        = string
  description = "AMI ID used for EC2 instances in every environment"
  default     = "ami-07062e2a343acc423"
}

variable "instance_type" {
  type        = string
  description = "Instance type used for EC2 instances in every environment"
  default     = "t3.micro"
}

# Path to your PUBLIC key file (never commit the private key).
# Generate one locally with: ssh-keygen -t rsa -b 2048 -f terra-key
variable "public_key_path" {
  type        = string
  description = "Path to the SSH public key (.pub) file used for EC2 access"
  default     = "./terra-key.pub"
}
