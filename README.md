# Production Infra Terraform Repo

This repository provisions production-grade AWS infrastructure for microservices deployment.

## Components
- Remote backend: S3 + DynamoDB locking
- VPC (public/private subnets)
- NAT Gateway
- EKS cluster (control plane)
- EKS node groups (data plane)
- EKS addons
- ECR repositories for microservices

## Steps

### 1. Bootstrap backend
cd backend
terraform init
terraform apply

### 2. Deploy environment infra
cd environments/prod
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
