Terraform for AWS EKS deployment

This folder provisions:

- VPC (created by the EKS module)
- EKS cluster with a managed node group
- ECR repositories for frontend and backend
- IAM Role for GitHub Actions (OIDC) with permissions to push to ECR

Usage:

1. Review `variables.tf` and create `terraform/terraform.tfvars` with your values (see `terraform.tfvars.example`).
2. Initialize and apply:

```bash
cd terraform
terraform init
terraform apply
```

After apply, note the outputs for cluster endpoint and the IAM role ARN for GitHub Actions.
