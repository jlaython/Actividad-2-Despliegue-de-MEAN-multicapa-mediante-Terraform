output "app_instance_id" {
  description = "Instance ID for app node"
  value       = aws_instance.app.id
}

output "app_public_ip" {
  description = "Public IP for app node"
  value       = aws_instance.app.public_ip
}

output "app_private_ip" {
  description = "Private IP for app node"
  value       = aws_instance.app.private_ip
}

output "mongodb_public_ip" {
  description = "Public IP for MongoDB node"
  value       = aws_instance.mongodb.public_ip
}

output "mongodb_private_ip" {
  description = "Private IP for MongoDB node"
  value       = aws_instance.mongodb.private_ip
}
