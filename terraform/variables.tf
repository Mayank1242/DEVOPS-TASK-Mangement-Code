variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "task-mgmt-cluster"
}

variable "cluster_version" {
  description = "EKS Kubernetes version"
  type        = string
  default     = "1.27"
}

variable "node_instance_type" {
  description = "EC2 instance type for node group"
  type        = string
  default     = "t3.medium"
}

variable "desired_capacity" {
  type    = number
  default = 2
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 3
}

variable "ecr_frontend_name" {
  description = "ECR repository name for frontend"
  type        = string
  default     = "task/frontend-repo"
}

variable "ecr_backend_name" {
  description = "ECR repository name for backend"
  type        = string
  default     = "task/backend-repo"
}

variable "github_oidc_thumbprint" {
  description = "Thumbprint for GitHub Actions OIDC provider (SHA1). Default is GitHub recommended thumbprint."
  type        = string
  default     = "6938fd4d98bab03faadb97b34396831e3780aea1"
}

variable "github_role_name" {
  description = "IAM role name to create for GitHub Actions OIDC"
  type        = string
  default     = "github-actions-oidc-role"
}

variable "github_allowed_subs" {
  description = "List of allowed 'sub' values for OIDC tokens (e.g. 'repo:OWNER/REPO:ref:refs/heads/main'). Use ['repo:OWNER/REPO:*'] to allow all refs."
  type        = list(string)
  default     = []
}
