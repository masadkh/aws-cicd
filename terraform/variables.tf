variable "aws_region" {
  description = "AWS region for the deployment."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used for AWS resource names."
  type        = string
  default     = "devops-cicd"
}

variable "environment" {
  description = "Deployment environment label."
  type        = string
  default     = "demo"
}

variable "github_repository" {
  description = "GitHub repository allowed to assume the deployment role, in owner/name format."
  type        = string
  default     = "masadkh/aws-cicd"
}

variable "ecr_repository_name" {
  description = "ECR repository name."
  type        = string
  default     = "asad/devops-cicd-app"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "vpc_id" {
  description = "VPC in which to create the instance security group."
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID for the demo instance. The subnet must have a route to the internet."
  type        = string
}

variable "allowed_http_cidrs" {
  description = "CIDR ranges allowed to access the HTTP application. Defaults to the public internet."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ami_id" {
  description = "Optional pinned Amazon Linux 2023 AMI ID. Leave empty to select the latest matching AL2023 image at plan time."
  type        = string
  default     = ""
}

variable "root_volume_size" {
  description = "Encrypted root EBS volume size in GiB."
  type        = number
  default     = 8
}
