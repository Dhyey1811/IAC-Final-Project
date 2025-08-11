## AWS Infrastructure Automation with Terraform and CloudFormation
## Overview
This project automates the deployment of AWS infrastructure using Terraform and AWS CloudFormation, demonstrating Infrastructure as Code (IaC) best practices. It provisions a multi-service environment including Amazon S3 Buckets, EC2 Instances, and RDS MySQL Database. Both Terraform (.tf) and CloudFormation (.yaml) are used to showcase cross-tool deployment capabilities.
## Project Scope
The setup ensures:
- Private and secure AWS storage and compute resources.
- Modular, reusable, and dynamic infrastructure code.
- Automated provisioning using IaC principles.
- Clear documentation for replication.
## Infrastructure Components
## 1. S3 Buckets
Terraform:
- Created 4 private S3 buckets (no public access).
- Enabled versioning on all buckets.
CloudFormation:
- Created 3 private S3 buckets with PublicAccessBlockConfiguration.
- Versioning enabled.
## 2. VPC & EC2 Instance
Terraform:
- Custom VPC with subnets and route tables.
- EC2 instance with dynamic AMI and instance type variables.
- SSH access enabled on port 22.
CloudFormation:
- EC2 instance deployed in a configured VPC.
- Internet Gateway, route tables, and outputs for EC2 public IP.
## 3. RDS MySQL Instance
## Terraform:
- MySQL RDS instance (db.t3.micro) in a dedicated DB subnet group.
- Parameters like DB name, username, and password via terraform.tfvars.
## CloudFormation:
- RDS instance with public access (for demo purposes).
- Security group allowing MySQL traffic on port 3306.
## Dynamic Configuration
- Terraform variables defined in variables.tf and terraform.tfvars.
- CloudFormation parameters for flexible deployment.
- No hardcoding of sensitive values in code.
## State Management
- Terraform state stored locally for this project.
- CloudFormation stacks deployed via AWS CLI and AWS Console.
## File Structure
terraform/
  main.tf
  variables.tf
  terraform.tfvars
  backend.tf
  provider.tf
cloudformation/
  s3.yaml
  ec2.yaml
  rds.yaml
README.md
.gitignore
## How to Deploy
## Terraform Deployment
cd terraform
terraform init
terraform plan
terraform apply
## CloudFormation Deployment (AWS CLI)
aws cloudformation create-stack --stack-name s3-stack --template-body file://cloudformation/s3.yaml
aws cloudformation create-stack --stack-name ec2-stack --template-body file://cloudformation/ec2.yaml
aws cloudformation create-stack --stack-name rds-stack --template-body file://cloudformation/rds.yaml

## Repository
GitHub Repo Link: https://github.com/Dhyey1811/IAC-Final-Project
Author
Name: Dhyey
Course: PROG 8870 - Final Project
Instructor: [Add Instructor Name]
