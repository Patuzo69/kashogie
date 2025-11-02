# Kashogie DevOps Guide

## Prerequisites
- Terraform installed
- AWS CLI configured (aws configure)
- Docker Hub credentials
- GitHub repository created

## Terraform Deployment
1. Edit infra/terraform/variables.tf with:
   - key_name
   - public_key_path
   - domain_name = "kashogie.com"
   - record_name = "api"
2. Run:
```bash
cd infra/terraform
terraform init
tf plan
terraform apply -auto-approve
```
3. Note EC2 public IP and DNS.

## GitHub Secrets
- DOCKERHUB_USER
- DOCKERHUB_TOKEN
- EC2_HOST
- EC2_SSH_KEY

## CI/CD
- Push to main branch
- GitHub Actions builds backend + frontend, pushes to Docker Hub, and deploys to EC2
