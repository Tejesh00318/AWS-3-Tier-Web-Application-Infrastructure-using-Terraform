# AWS 3-Tier Web Application Infrastructure using Terraform

This project provisions a production-like **3-Tier Architecture** on AWS using Terraform.

## Architecture Overview

- **Presentation Tier**: Application Load Balancer (Public Subnets)
- **Application Tier**: Auto Scaling Group with EC2 instances (Private Subnets)
- **Data Tier**: Amazon RDS MySQL (Private Subnets)
- **Storage**: S3 Bucket (Private)
- **Networking**: Custom VPC with Public & Private Subnets, NAT Gateway, Internet Gateway

## Modules Used

| Module     | Description                          |
|------------|--------------------------------------|
| `vpc`      | VPC, Subnets, IGW, NAT, Route Tables |
| `security` | Security Groups (ALB, App, RDS)      |
| `compute`  | ALB + Target Group + ASG + Launch Template |
| `database` | RDS MySQL + DB Subnet Group          |
| `s3`       | Private S3 Bucket with encryption    |

## Prerequisites

- AWS Account
- Terraform >= 1.5
- AWS CLI configured

## How to Deploy

```bash
terraform init
terraform plan
terraform apply
