# AWS 3-Tier Web Application with Terraform

Modular Infrastructure as Code that provisions a 3-tier web application environment on AWS (`ap-south-1`, Mumbai): load balancer, auto-scaled compute and a private MySQL database, plus S3 asset storage.

## Architecture

```mermaid
flowchart TB
    U([Internet]) --> ALB
    subgraph VPC
        subgraph Public["Public subnets (x2)"]
            ALB[Application Load Balancer<br/>HTTP listener]
            NAT[NAT Gateway]
        end
        subgraph Private["Private subnets (x2)"]
            ASG[Auto Scaling Group<br/>Amazon Linux EC2]
            RDS[(RDS MySQL 8.0)]
        end
    end
    ALB --> ASG
    ASG --> RDS
    ASG -.outbound.-> NAT
    S3[(S3 assets bucket)]
```

| Tier | AWS services |
|---|---|
| Presentation / entry | Application Load Balancer, target group, HTTP listener |
| Application | Launch template, Auto Scaling Group |
| Data | RDS for MySQL |
| Storage | S3 |
| Network | VPC, subnets, Internet Gateway, NAT Gateway, Elastic IP, route tables |

## Project Metrics

| Metric | Value |
|---|---|
| Managed resources | 29 |
| Data sources | 2 (availability zones, Amazon Linux AMI) |
| Terraform modules | 5 (`vpc`, `security`, `compute`, `database`, `s3`) |
| Terraform outputs | 10 |
| Subnets | 4 (2 public, 2 private) |
| Security groups | 3 (ALB, app, RDS) |
| RDS creation time | 5 min 1 s |

## Database Configuration

| Setting | Value |
|---|---|
| Engine | MySQL 8.0 |
| Instance class | `db.t3.micro` |
| Storage | 20 GB gp3, autoscaling up to 50 GB |
| Publicly accessible | No |
| Multi-AZ | No |

## Security

- RDS is not publicly accessible.
- Separate security groups for the load balancer, application and database tiers.
- S3 bucket has versioning, server-side encryption and a public access block.

## Usage

Prerequisites: Terraform, and AWS credentials with permission to create the resources above.

```bash
terraform init
terraform plan
terraform apply
```

Remove everything when finished, as the NAT Gateway, ALB, EC2 and RDS can incur charges:

```bash
terraform destroy
```

## Deployment Output

Excerpt from the final apply, which added the database to the existing stack.

```text
Plan: 1 to add, 0 to change, 0 to destroy.

module.database.aws_db_instance.main: Creating...
module.database.aws_db_instance.main: Creation complete after 5m1s

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:

alb_dns_name       = "3tier-webapp-dev-alb-<id>.ap-south-1.elb.amazonaws.com"
alb_sg_id          = "sg-xxxxxxxx"
app_sg_id          = "sg-xxxxxxxx"
asg_name           = "3tier-webapp-dev-asg"
private_subnet_ids = ["subnet-xxxxxxxx", "subnet-xxxxxxxx"]
public_subnet_ids  = ["subnet-xxxxxxxx", "subnet-xxxxxxxx"]
rds_endpoint       = "app-dev-mysql.<id>.ap-south-1.rds.amazonaws.com:3306"
rds_sg_id          = "sg-xxxxxxxx"
s3_bucket_name     = "3tier-webapp-dev-assets-<suffix>"
vpc_id             = "vpc-xxxxxxxx"
```

## Future Improvements

- HTTPS listener with an ACM certificate
- Multi-AZ RDS with automated backups (retention is currently 0) and deletion protection
- Database password managed by AWS Secrets Manager
- Remote Terraform state in S3 with locking
- CI/CD pipeline for `plan` and `apply`
