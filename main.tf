# Production Environment
module "prd-app" {
  source          = "./aws_infra"
  my-env          = "prd"
  instance-type   = var.instance_type
  ami-id          = var.ami_id
  instance-count  = 3
  key-name        = aws_key_pair.terra-key.key_name
  security-groups = [aws_security_group.my-sg.name]
}

# Staging Environment
module "stg-app" {
  source          = "./aws_infra"
  my-env          = "stg"
  instance-type   = var.instance_type
  ami-id          = var.ami_id
  instance-count  = 2
  key-name        = aws_key_pair.terra-key.key_name
  security-groups = [aws_security_group.my-sg.name]
}

# Development Environment
module "dev-app" {
  source          = "./aws_infra"
  my-env          = "dev"
  instance-type   = var.instance_type
  ami-id          = var.ami_id
  instance-count  = 1
  key-name        = aws_key_pair.terra-key.key_name
  security-groups = [aws_security_group.my-sg.name]
}

