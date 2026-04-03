# 🏗️ Terraform to Create Multi-Environment AWS Infrastructure

A production-ready **Infrastructure as Code (IaC)** project built with Terraform that provisions and manages isolated AWS environments like Development, Staging, and Production by using a reusable modular architecture.

## 🏗️ Architecture Diagram

![Architecture Diagram](diagrams/1.png)

## 🏗️ Architecture Diagram
 
```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           TERRAFORM CONFIGURATION                           │
│                                   main.tf                                   │
└─────────────────────────────────────────────────────────────────────────────┘
                                      │
                    ┌─────────────────┼─────────────────┐
                    │                 │                 │
                    ▼                 ▼                 ▼
          ┌─────────────────┐ ┌─────────────────┐ ┌─────────────────┐
          │   DEV Module    │ │   STG Module    │ │   PRD Module    │
          │   (1 instance)  │ │   (2 instances) │ │   (3 instances) │
          └────────┬────────┘ └────────┬────────┘ └────────┬────────┘
                   │                   │                   │
                   └───────────────────┼───────────────────┘
                                       │
                          ┌────────────▼────────────┐
                          │     AWS INFRA MODULE     │
                          │       (aws_infra/)       │
                          └────────────┬────────────┘
                                       │
        ┌──────────────────────────────┼──────────────────────────────┐
        │                              │                              │
        ▼                              ▼                              ▼
┌───────────────┐              ┌───────────────┐              ┌───────────────┐
│     S3        │              │   DynamoDB    │              │     EC2       │
│   Buckets     │              │    Tables     │              │  Instances    │
│               │              │               │              │               │
│ • Dev bucket  │              │ • Dev table   │              │ • Dev (1)     │
│ • Stg bucket  │              │ • Stg table   │              │ • Stg (2)     │
│ • Prd bucket  │              │ • Prd table   │              │ • Prd (3)     │
└───────────────┘              └───────────────┘              └───────────────┘
```

## ✨ Features

- 🔁 **Reusable Modules** - Single `aws_infra` module reused across all environments with different configurations.
- 🌍 **Multi-Environment Support** - Isolated Dev, Staging, and Production environments from one codebase.
- 🖥️ **EC2 Provisioning** - Environment specific instance types and counts via variables.
- 🪣 **S3 Bucket Management** - Per-environment S3 buckets for storage and state management.
- 🗄️ **DynamoDB Tables** - NoSQL tables provisioned per environment with configurable settings.
- 🔐 **State Locking** - DynamoDB-based remote state locking to prevent concurrent modifications.
- 📦 **Variable Driven** - All environment specific values managed via Terraform variables.
- 🔑 **SSH Key Management** - Secure EC2 access via generated key pairs.

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| **IaC Tool** | Terraform |
| **Cloud Provider** | AWS |
| **Compute** | Amazon EC2 |
| **Storage** | Amazon S3 |
| **Database** | Amazon DynamoDB |
| **Auth** | AWS IAM, SSH Key Pairs |
| **State Backend** | S3 + DynamoDB (Remote State) |

## 📁 Project Structure

```
terraform-project/
├── .terraform/                  # Terraform plugins and providers (auto-generated)
│   ├── modules/                 # Cached module metadata
│   └── providers/               # Downloaded provider binaries
│
├── aws_infra/                   # Reusable Terraform module
│   ├── my_bucket.tf             # S3 bucket resource
│   ├── my_instance.tf           # EC2 instance resource
│   ├── my_table.tf              # DynamoDB table resource
│   └── my_variables.tf          # Module input variables
│
├── main.tf                      # Root: invokes module for each environment
├── variables.tf                 # Root-level variable declarations
├── output.tf                    # Output values (IPs, bucket names, etc.)
├── providers.tf                 # AWS provider configuration
├── dynamodb.tf                  # DynamoDB config (root level)
├── ec2.tf                       # EC2 config (root level)
├── s3.tf                        # S3 config (root level)
├── terraform.tf                 # Terraform & backend configuration
├── terra-key                    # SSH private key (keep secret!)
├── terra-key.pub                # SSH public key
├── terraform.tfstate            # Current state file
├── terraform.tfstate.backup     # Previous state backup
└── .terraform.lock.hcl          # Provider dependency lock file
```

## ⚙️ Module Configuration

The `aws_infra` module accepts the following input variables:

| Variable | Description | Dev | Staging | Production |
|----------|-------------|-----|---------|------------|
| `my-env` | Environment name prefix | `dev` | `stg` | `prd` |
| `instance-type` | EC2 instance type | `t3.micro` | `t3.micro` | `t3.micro` |
| `ami-id` | Amazon Machine Image ID | `ami-07062e2a343acc423` | `ami-07062e2a343acc423` | `ami-07062e2a343acc423` |
| `instance-count` | Number of EC2 instances | `1` | `2` | `3` |

## 🚀 Getting Started

#### Prerequisites

- Terraform `>= 1.0`
- AWS CLI configured with appropriate IAM permissions
- An AWS account with access to EC2, S3, and DynamoDB

#### Required IAM Permissions

```json
{
  "Effect": "Allow",
  "Action": [
    "ec2:*",
    "s3:*",
    "dynamodb:*",
    "iam:GetUser"
  ],
  "Resource": "*"
}
```

#### Step 1: Clone the Repository

```bash
git clone https://github.com/your-username/terraform-multi-env-aws.git
cd terraform-multi-env-aws
```

#### Step 2: Configure AWS CLI

```bash
aws configure

# Enter:
# AWS Access Key ID: YOUR_ACCESS_KEY
# AWS Secret Access Key: YOUR_SECRET_KEY
# Default region: us-east-1
# Default output format: json

# Verify
aws sts get-caller-identity
```

#### Step 3: Initialize Terraform

```bash
terraform init
```

This will download the AWS provider plugin and initialize the module.

#### Step 4: Review the Plan

```bash
terraform plan
```

You should see resources being created for all three environments (dev, stg, prd).

#### Step 5: Apply the Infrastructure

```bash
terraform apply
```

Type `yes` when prompted to confirm.

## 📋 Environment Overview

#### `main.tf` — Module Invocations

```hcl
# Development Environment
module "dev-app" {
  source         = "./aws_infra"
  my-env         = "dev"
  instance-type  = "t3.micro"
  ami-id         = "ami-07062e2a343acc423"
  instance-count = 1
}

# Staging Environment
module "stg-app" {
  source         = "./aws_infra"
  my-env         = "stg"
  instance-type  = "t3.micro"
  ami-id         = "ami-07062e2a343acc423"
  instance-count = 2
}

# Production Environment
module "prd-app" {
  source         = "./aws_infra"
  my-env         = "prd"
  instance-type  = "t3.micro"
  ami-id         = "ami-07062e2a343acc423"
  instance-count = 3
}
```

## 📊 Resources Created Per Environment

| Resource | Dev | Staging | Production |
|----------|-----|---------|------------|
| EC2 Instances | 1 | 2 | 3 |
| S3 Buckets | 1 (`dev-*`) | 1 (`stg-*`) | 1 (`prd-*`) |
| DynamoDB Tables | 1 (`dev-*`) | 1 (`stg-*`) | 1 (`prd-*`) |

## 🔧 Useful Terraform Commands

```bash
# Initialize and download providers
terraform init

# Preview changes before applying
terraform plan

# Apply all changes
terraform apply

# Apply only a specific module/environment
terraform apply -target=module.dev-app
terraform apply -target=module.stg-app
terraform apply -target=module.prd-app

# Show current state
terraform show

# List all resources in state
terraform state list

# View outputs
terraform output

# Destroy all infrastructure
terraform destroy

# Destroy only a specific environment
terraform destroy -target=module.dev-app

# Format all .tf files
terraform fmt

# Validate configuration
terraform validate
```

## 📊 Monitoring & Verification

```bash
# Verify EC2 instances are running
aws ec2 describe-instances \
  --filters "Name=instance-state-name,Values=running" \
  --query "Reservations[*].Instances[*].[InstanceId,Tags[?Key=='Name'].Value|[0],State.Name]" \
  --output table

# List all S3 buckets
aws s3 ls

# List DynamoDB tables
aws dynamodb list-tables --output table

# Check Terraform state
terraform state list
```

## 🧹 Cleanup

```bash
# Destroy all environments
terraform destroy

# Destroy specific environment only
terraform destroy -target=module.dev-app

# Type 'yes' when prompted
```

## 🎓 Conclusion

This project demonstrates a clean, modular approach to AWS infrastructure provisioning using Terraform. By encapsulating resource definitions inside the `aws_infra` module and driving differences through variables, the same infrastructure blueprint is reused cleanly across Development, Staging, and Production environments, reducing code duplication and making changes predictable and auditable.


*Built with ❤️ by **Naman Pandey** | Infrastructure as Code | Terraform + AWS 🚀*