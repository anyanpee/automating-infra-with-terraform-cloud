# PBL Infrastructure Project

Production-grade AWS infrastructure built with Terraform, configured with Ansible, and deployed via Terraform Cloud.

## Architecture

- **VPC** - custom VPC with public and private subnets across 2 availability zones
- **Security** - layered security groups for ALB, Nginx, WordPress, Tooling, and RDS
- **ALB** - external ALB (public) and internal ALB (private) with target groups
- **EFS** - encrypted shared filesystem for WordPress content
- **RDS** - MySQL 8.0 database in private subnets
- **Compute** - Auto Scaling Groups for Bastion, Nginx, WordPress, and Tooling

## Repository Structure

```
PBL/
├── modules/          # Reusable Terraform modules
├── environments/     # Dev, Test, Prod configurations
├── ansible/          # Server configuration management
└── packer/           # Custom AMI builds
```

## Environments

| Environment | Branch | CIDR        | Deployment      |
|-------------|--------|-------------|-----------------|
| dev         | dev    | 10.0.0.0/16 | Auto on push    |
| test        | test   | 10.2.0.0/16 | Manual approval |
| prod        | main   | 10.1.0.0/16 | Manual approval |

## Prerequisites

- Terraform >= 1.0
- Ansible >= 2.12
- Packer >= 1.9
- AWS CLI configured
- Terraform Cloud account

## Security

- State files stored in S3 with encryption and DynamoDB locking
- Secrets managed via Terraform Cloud workspace variables
- No credentials or .tfvars files committed to this repository
- See terraform.tfvars.example for required variable structure

Dev branch automatic trigger test - Terraform Cloud.

Testing automatic Terraform Cloud runs from VS Code.

OAuth trigger verification - Test 2.
