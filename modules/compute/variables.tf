variable "name_prefix" {
  description = "Name prefix for compute resources"
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}

variable "app_instance_type" {
  description = "Instance type for app node"
  type        = string
}

variable "mongodb_instance_type" {
  description = "Instance type for MongoDB node"
  type        = string
}

variable "app_subnet_id" {
  description = "Subnet id for app node"
  type        = string
}

variable "mongodb_subnet_id" {
  description = "Subnet id for mongodb node"
  type        = string
}

variable "app_security_group_id" {
  description = "Security group id for app node"
  type        = string
}

variable "mongo_security_group_id" {
  description = "Security group id for mongodb node"
  type        = string
}

variable "app_port" {
  description = "Node.js app port"
  type        = number
  default     = 3000
}

variable "mongodb_port" {
  description = "MongoDB port"
  type        = number
  default     = 27017
}

variable "create_iam_instance_profile" {
  description = "Create IAM role and instance profile for EC2 (requires IAM permissions)"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
