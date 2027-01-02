output "karpenter_node_role_name" {
  description = "Karpenter EC2 node IAM role name"
  value       = aws_iam_role.karpenter_node_role.name
}

output "karpenter_node_role_arn" {
  description = "Karpenter EC2 node IAM role ARN"
  value       = aws_iam_role.karpenter_node_role.arn
}

output "karpenter_node_instance_profile_name" {
  description = "Karpenter EC2 node instance profile name"
  value       = aws_iam_instance_profile.karpenter_node_profile.name
}
