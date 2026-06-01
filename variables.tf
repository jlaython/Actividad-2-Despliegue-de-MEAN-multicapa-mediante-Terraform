variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-west-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "stack-mean"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.50.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Two public subnets for ALB/NAT"
  type        = list(string)
  default     = ["10.50.1.0/24", "10.50.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Two private subnets for backend resources"
  type        = list(string)
  default     = ["10.50.11.0/24", "10.50.12.0/24"]
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH into EC2 instances"
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_name" {
  description = "Existing AWS key pair name for EC2 SSH access"
  type        = string
}

variable "app_instance_type" {
  description = "EC2 type for Nginx+Node.js instance"
  type        = string
  default     = "t3.micro"
}

variable "mongodb_instance_type" {
  description = "EC2 type for MongoDB instance"
  type        = string
  default     = "t3.micro"
}

variable "app_port" {
  description = "Internal Node.js app port"
  type        = number
  default     = 3000
}

variable "mongodb_port" {
  description = "MongoDB port"
  type        = number
  default     = 27017
}

variable "create_iam_instance_profile" {
  description = "Set to true if user has iam:CreateRole permissions"
  type        = bool
  default     = false
}

variable "common_tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default = {
    Project     = "Stack_MEAN"
    ManagedBy   = "Terraform"
    Environment = "lab"
  }
}
