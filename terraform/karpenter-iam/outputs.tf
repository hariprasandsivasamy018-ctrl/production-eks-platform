
output "karpenter_controller_role_name" {
  description = "Karpenter controller IAM role name"
  value       = aws_iam_role.karpenter_controller.name
}

output "karpenter_controller_role_arn" {
  description = "Karpenter controller IAM role ARN"
  value       = aws_iam_role.karpenter_controller.arn
}
