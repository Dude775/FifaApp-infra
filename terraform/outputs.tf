output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "ecr_registry" {
  description = "ECR registry host"
  value       = split("/", aws_ecr_repository.frontend.repository_url)[0]
}

output "ecr_frontend_uri" {
  description = "Frontend ECR repository URI"
  value       = aws_ecr_repository.frontend.repository_url
}

output "ecr_backend_uri" {
  description = "Backend ECR repository URI"
  value       = aws_ecr_repository.backend.repository_url
}

output "configure_kubectl" {
  description = "Command to configure kubectl for the cluster"
  value       = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.region}"
}
