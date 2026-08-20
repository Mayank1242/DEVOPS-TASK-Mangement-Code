module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 19.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  manage_aws_auth = true

  vpc_create = true

  node_groups = {
    default = {
      desired_capacity = var.desired_capacity
      max_capacity     = var.max_size
      min_capacity     = var.min_size
      instance_types   = [var.node_instance_type]
    }
  }
}

resource "aws_ecr_repository" "frontend" {
  name = var.ecr_frontend_name
}

resource "aws_ecr_repository" "backend" {
  name = var.ecr_backend_name
}

# Create GitHub OIDC provider (token.actions.githubusercontent.com)
resource "aws_iam_openid_connect_provider" "github" {
  url             = "https://token.actions.githubusercontent.com"
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [var.github_oidc_thumbprint]
}

# IAM role for GitHub Actions to assume via OIDC
data "aws_iam_policy_document" "github_assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    actions = ["sts:AssumeRoleWithWebIdentity"]

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    dynamic "condition" {
      for_each = length(var.github_allowed_subs) > 0 ? [1] : []
      content {
        test     = "StringLike"
        variable = "token.actions.githubusercontent.com:sub"
        values   = var.github_allowed_subs
      }
    }
  }
}

resource "aws_iam_role" "github_oidc_role" {
  name               = var.github_role_name
  assume_role_policy = data.aws_iam_policy_document.github_assume_role.json
}

# Inline policy: allow ECR push/pull and STS get-caller-identity
data "aws_iam_policy_document" "ecr_push" {
  statement {
    effect = "Allow"
    actions = [
      "ecr:GetAuthorizationToken",
      "ecr:BatchCheckLayerAvailability",
      "ecr:InitiateLayerUpload",
      "ecr:UploadLayerPart",
      "ecr:CompleteLayerUpload",
      "ecr:PutImage",
      "ecr:CreateRepository",
      "ecr:DescribeRepositories",
      "ecr:GetRepositoryPolicy",
    ]
    resources = ["*"]
  }

  statement {
    effect = "Allow"
    actions = ["sts:GetCallerIdentity"]
    resources = ["*"]
  }
}

resource "aws_iam_role_policy" "github_ecr_policy" {
  name   = "github-actions-ecr-policy"
  role   = aws_iam_role.github_oidc_role.id
  policy = data.aws_iam_policy_document.ecr_push.json
}
