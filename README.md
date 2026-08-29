# 🏗️ Terraform Multi-Environment AWS Infrastructure

An **Infrastructure as Code (IaC)** project built with Terraform that provisions isolated AWS
environments like Development, Staging, and Production, using a single reusable module.

## 🏗️ Architecture Diagram

![Architecture Diagram](diagrams/1.png)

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

Shared once, at root level (used by every instance in every environment):
Key Pair (terra-key) + Security Group (allow-ports) + Default VPC
```

## ✨ Features

- 🔁 **Reusable Module**: Single `aws_infra` module reused across all environments with different configurations.
- 🌍 **Multi-Environment Support**: Isolated Dev, Staging, and Production environments from one codebase.
- 🖥️ **EC2 Provisioning**: Environment specific instance counts via a `count` variable.
- 🪣 **S3 Bucket Management**: Per environment S3 bucket, name prefixed by environment.
- 🗄️ **DynamoDB Tables**: Per environment NoSQL table, `PAY_PER_REQUEST` billing.
- 🔑 **Shared SSH Access**: One key pair + one security group, created once at root and passed into every module call (no duplication).
- 📤 **Module Outputs**: Every module call exposes its instance IPs, bucket name, and table name, aggregated at the root as per-environment outputs.

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| **IaC Tool** | Terraform (`>= 1.0`, tested on 1.13.x) |
| **Cloud Provider** | AWS |
| **Provider Version** | `hashicorp/aws` `6.39.0` |
| **Compute** | Amazon EC2 |
| **Storage** | Amazon S3 |
| **Database** | Amazon DynamoDB |
| **Auth** | AWS IAM, SSH Key Pair |

## 📁 Project Structure

```
Terraform-Multi-Env-AWS/
├── aws_infra/                   # Reusable Terraform module
│   ├── my_bucket.tf             # S3 bucket resource
│   ├── my_instance.tf           # EC2 instance resource (count-based)
│   ├── my_table.tf              # DynamoDB table resource
│   ├── my_variables.tf          # Module input variables
│   └── my_outputs.tf            # Module outputs (instance IPs, bucket, table)
│
├── main.tf                      # Root: invokes the module for dev / stg / prd
├── variables.tf                 # Root-level shared variables (ami_id, instance_type, public_key_path)
├── key_and_sg.tf                # Shared key pair + security group + default VPC
├── output.tf                    # Root outputs, aggregated per environment
├── providers.tf                 # AWS provider configuration
├── terraform.tf                 # Terraform + required provider version
└── diagrams/

```

## ⚙️ Module Configuration

The `aws_infra` module accepts:

| Variable | Description | Dev | Staging | Production |
|----------|-------------|-----|---------|------------|
| `my-env` | Environment name prefix | `dev` | `stg` | `prd` |
| `instance-type` | EC2 instance type | `t3.micro` | `t3.micro` | `t3.micro` |
| `ami-id` | Amazon Machine Image ID | `ami-07062e2a343acc423` | `ami-07062e2a343acc423` | `ami-07062e2a343acc423` |
| `instance-count` | Number of EC2 instances | `1` | `2` | `3` |
| `key-name` | Shared key pair name (from root) | `terra-key` | `terra-key` | `terra-key` |
| `security-groups` | Shared security group name (from root) | `allow-ports` | `allow-ports` | `allow-ports` |

## 🚀 Getting Started

#### Prerequisites

- Terraform `>= 1.0`
- AWS CLI configured with appropriate IAM permissions
- An AWS account with access to EC2, S3, and DynamoDB
- Sufficient EC2 **vCPU quota** for 6 instances total (dev 1 + stg 2 + prd 3). With `t3.micro`
  (2 vCPU each) that's 12 vCPUs — check your account's "Running On-Demand Standard instances"
  quota under Service Quotas if you hit `VcpuLimitExceeded`.

#### Step 1: Clone the repository

```bash
git clone https://github.com/your-username/terraform-multi-env-aws.git
cd terraform-multi-env-aws
```

#### Step 2: Generate your own SSH key pair

```bash
ssh-keygen -t rsa -b 2048 -f terra-key -N ""
```

This creates `terra-key` (private — never commit) and `terra-key.pub` (public — keep in the
project root). The private key is already excluded via `.gitignore`.

#### Step 3: Configure AWS CLI

```bash
aws configure
aws sts get-caller-identity   # confirms credentials work
```

#### Step 4: Initialize Terraform

```bash
terraform init
```

#### Step 5: Review the plan

```bash
terraform plan
```

You should see 15 resources planned: 1 VPC (default), 1 key pair, 1 security group, 3 S3 buckets,
3 DynamoDB tables, and 6 EC2 instances (1 dev + 2 stg + 3 prd).

#### Step 6: Apply

```bash
terraform apply
```

Type `yes` when prompted.

## 📊 Resources Created

| Resource | Scope | Count |
|----------|-------|-------|
| Default VPC | Root (shared) | 1 |
| Key Pair (`terra-key`) | Root (shared) | 1 |
| Security Group (`allow-ports`) | Root (shared) | 1 |
| EC2 Instances | dev(1) + stg(2) + prd(3) | 6 |
| S3 Buckets | 1 per environment | 3 |
| DynamoDB Tables | 1 per environment | 3 |
| **Total** | | **15** |

## 📤 Outputs

After `terraform apply`, `terraform output` shows, per environment:

```
dev_instance_ips / stg_instance_ips / prd_instance_ips
dev_bucket_name  / stg_bucket_name  / prd_bucket_name
dev_table_name   / stg_table_name   / prd_table_name
```

## 🔧 Useful Terraform Commands

```bash
# Preview changes before applying
terraform plan

# Apply all changes
terraform apply

# Apply only a specific environment
terraform apply -target=module.dev-app
terraform apply -target=module.stg-app
terraform apply -target=module.prd-app

# List all resources actually in state (ground truth)
terraform state list

# View outputs
terraform output

# Destroy everything
terraform destroy

# Destroy only a specific environment
terraform destroy -target=module.dev-app

# Format / validate
terraform fmt
terraform validate
```

## 🩺 Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `VcpuLimitExceeded` on EC2 create | Account's default vCPU quota (usually 8) is less than what 6× `t3.micro` needs (12 vCPU) | Switch to `t2.micro` (1 vCPU each), reduce instance counts, or request a quota increase via Service Quotas |
| `aws_s3_bucket` stuck on "Still creating..." for several minutes | Network/firewall interfering with S3's virtual-hosted-style requests | Add `s3_use_path_style = true` to the `provider "aws"` block in `providers.tf` |
| `InvalidKeyPair.Duplicate` / `InvalidGroup.Duplicate` / `ResourceInUseException` on re-apply | A previous `apply` was interrupted after AWS created the resource but before Terraform recorded it in state | Delete the duplicate resource in the AWS Console (or `terraform import` it), then re-apply |
| `Error acquiring the state lock` | A previous `terraform` process is still running in the background | `Get-Process terraform \| Stop-Process -Force` (Windows), then retry |
| No output for module resources | Module has no `outputs.tf` | Already fixed here via `aws_infra/my_outputs.tf` — confirm your outputs show per-environment values |

## 🧹 Cleanup

```bash
terraform destroy
```

Type `yes` to confirm. Always destroy when you're done experimenting to avoid ongoing AWS charges.

## 🔐 Security Notes

- `terra-key` (private key) is **never** committed, generate your own locally (Step 2 above).
- `terraform.tfstate` can contain sensitive resource attributes, never commit it for team use,
  move to a remote backend (e.g. S3 + DynamoDB for locking) instead of local state.
- The security group opens SSH (port 22) to `0.0.0.0/0` for convenience. Restrict `cidr_blocks`
  to your own IP for anything beyond local testing.

## 🎓 Conclusion

This project provisions AWS infrastructure using a single reusable `aws_infra` module, driven by
per-environment variables, with a shared key pair and security group created once at the root.
Module outputs make it possible to verify exactly what was created in each environment directly
from `terraform output`.


*Built with ❤️ by **Naman Pandey** | Infrastructure as Code | Terraform + AWS 🚀*