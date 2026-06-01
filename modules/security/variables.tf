variable "name_prefix" {
  description = "Name prefix for security resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to connect through SSH"
  type        = string
}

variable "mongodb_port" {
  description = "MongoDB port"
  type        = number
  default     = 27017
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
