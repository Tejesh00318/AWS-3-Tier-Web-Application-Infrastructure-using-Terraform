#-----------------------------
# VPC Outputs
#-----------------------------
output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public Subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private Subnet IDs"
  value       = module.vpc.private_subnet_ids
}

#-----------------------------
# Security Group Outputs
#-----------------------------
output "alb_sg_id" {
  value = module.security.alb_sg_id
}

output "app_sg_id" {
  value = module.security.app_sg_id
}

output "rds_sg_id" {
  value = module.security.rds_sg_id
}

#-----------------------------
# Compute Outputs
#-----------------------------
output "alb_dns_name" {
  description = "Application Load Balancer DNS Name - Open this in browser"
  value       = module.compute.alb_dns_name
}

output "asg_name" {
  value = module.compute.asg_name
}

#-----------------------------
# Database Outputs
#-----------------------------
output "rds_endpoint" {
  description = "RDS MySQL Endpoint"
  value       = module.database.rds_endpoint
}

#-----------------------------
# S3 Outputs
#-----------------------------
output "s3_bucket_name" {
  description = "S3 Bucket Name"
  value       = module.s3.bucket_name
}
