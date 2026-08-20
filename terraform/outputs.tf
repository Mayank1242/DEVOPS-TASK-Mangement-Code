output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_id
}

output "cluster_endpoint" {
  description = "EKS endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_certificate_authority_data" {
  value = module.eks.cluster_certificate_authority_data
}

output "frontend_ecr_repo_uri" {
  value = aws_ecr_repository.frontend.repository_url
}

output "backend_ecr_repo_uri" {
  value = aws_ecr_repository.backend.repository_url
}

output "github_oidc_role_arn" {
  value = aws_iam_role.github_oidc_role.arn
}
