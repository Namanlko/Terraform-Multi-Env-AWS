# Development Environment
module "dev-app" {
  source = "./aws_infra"
  my-env = "dev"
  instance-type = "t3.micro"
  ami-id = "ami-07062e2a343acc423"
  instance-count = 1
}

# Stagging Environment
module "stg-app" {
  source = "./aws_infra"
  my-env = "stg"
  instance-type = "t3.micro"
  ami-id = "ami-07062e2a343acc423"
  instance-count = 2
}

# Production Environment
module "prd-app" {
  source = "./aws_infra"
  my-env = "prd"
  instance-type = "t3.micro"
  ami-id = "ami-07062e2a343acc423"
  instance-count = 3
}
