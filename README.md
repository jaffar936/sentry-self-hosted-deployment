# Sentry Self-Hosted Deployment

Automated infrastructure and deployment solution for self-hosted Sentry using Terraform and Ansible.

## Overview

This project provides Infrastructure-as-Code (IaC) templates to deploy a self-hosted Sentry instance on AWS. It uses:
- **Terraform** to provision EC2 instances
- **Ansible** to configure and install Sentry with Docker Compose

## Prerequisites

- Terraform >= 1.0
- Ansible >= 2.9
- AWS CLI configured with appropriate credentials
- Valid AWS account with necessary permissions
- SSH key pair for EC2 access

## Project Structure

```
.
├── terraform/             # Infrastructure configuration
│   ├── main.tf            # Primary resource definitions
│   ├── provider.tf        # AWS provider configuration
│   ├── variables.tf       # Input variables
│   ├── outputs.tf         # Output values
│   ├── terraform.tfvars   # Variable values
│   └── modules/
│       └── ec2/           # EC2 module
│           ├── main.tf
│           ├── variables.tf
│           └── outputs.tf
├── ansible/               # Configuration management
│   ├── install_sentry.yml # Sentry installation playbook
│   └── inventory.ini      # Ansible inventory
└── README.md              # This file
```

## Getting Started


### 1. Set Terraform Variables

Edit [terraform/terraform.tfvars](terraform/terraform.tfvars) to configure:
- AWS region
- Instance type
- Key pair name
- VPC ID
- subnet ID
- Allowed SSH CIDR
- 

Example:
```hcl
aws_region = "us-east-1"
instance_type = "t3.large"
key_name = "your-key-pair"
vpc_id = "vpc-12345678"
subnet_id = "subnet-12345678"
allowed_ssh_cidr = "0.0.0.0/0" or your specific IP range
```

### 2. Deploy Infrastructure with Terraform

```bash
cd terraform

# Initialize Terraform
terraform init

# Review planned changes
terraform plan -var-file ./terraform.tfvars

# Apply infrastructure changes
terraform apply -var-file ./terraform.tfvars
```

The Terraform output will provide:
- EC2 instance IP

### 3. Configure Ansible Inventory

Update [ansible/inventory.ini](ansible/inventory.ini) with the EC2 instance details from Terraform:

```ini
[sentry]
sentry-server ansible_host=<PUBLIC_IP> ansible_user=ubuntu ansible_ssh_private_key_file=<PATH_TO_YOUR_PRIVATE_KEY>```

### 4. Deploy Sentry with Ansible

```bash
cd ansible

# Run the installation playbook
ansible-playbook -i inventory.ini install_sentry.yml
```

The playbook will:
- Install Docker and Docker Compose
- Configure Docker permissions
- Clone the Sentry self-hosted repository
- Run the Sentry installation script
- Start all services with Docker Compose

## Accessing Sentry

Once deployed, Sentry will be available at:
```
http://<your-ec2-instance-ip>:9000
```


