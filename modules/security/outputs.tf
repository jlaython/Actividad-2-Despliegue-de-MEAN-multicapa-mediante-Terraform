output "alb_sg_id" {
  description = "Security Group ID for ALB"
  value       = aws_security_group.alb.id
}

output "app_sg_id" {
  description = "Security Group ID for app node"
  value       = aws_security_group.app.id
}

output "mongo_sg_id" {
  description = "Security Group ID for MongoDB node"
  value       = aws_security_group.mongo.id
}
