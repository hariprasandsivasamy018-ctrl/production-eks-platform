
variable "project_name" {
  description = "Project name"
  type        = string
  default     = "production-eks"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "Existing EKS cluster name"
  type        = string
}

variable "oidc_provider_arn" {
  description = "IAM OIDC provider ARN for the EKS cluster"
  type        = string
}

variable "oidc_issuer" {
  description = "OIDC issuer hostpath without https://"
  type        = string
}

variable "karpenter_node_role_arn" {
  description = "IAM role ARN used by Karpenter EC2 nodes"
  type        = string
}
