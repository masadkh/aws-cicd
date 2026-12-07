output "ec2_public_ip" {
  description = "Public IPv4 address of the demo instance."
  value       = aws_instance.devops_server.public_ip
}

output "ec2_instance_id" {
  description = "EC2 instance ID for GitHub Actions SSM deployment."
  value       = aws_instance.devops_server.id
}

output "ecr_repository_url" {
  description = "ECR repository URL for application images."
  value       = aws_ecr_repository.app.repository_url
}

output "github_actions_role_arn" {
  description = "IAM role ARN to configure as the GitHub Actions AWS_ROLE_ARN variable."
  value       = aws_iam_role.github_actions.arn
}
