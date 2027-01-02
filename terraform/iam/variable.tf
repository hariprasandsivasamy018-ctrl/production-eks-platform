variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "demo-eks"
}

variable "project_name" {
  description = "Project name for resource tagging"
  type        = string
  default     = "production-eks-platform"
}
