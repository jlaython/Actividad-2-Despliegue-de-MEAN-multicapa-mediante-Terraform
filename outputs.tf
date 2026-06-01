output "app_public_ip" {
  description = "Public IP of Nginx+Node.js instance"
  value       = module.compute.app_public_ip
}

output "app_private_ip" {
  description = "Private IP of Nginx+Node.js instance"
  value       = module.compute.app_private_ip
}

output "mongodb_public_ip" {
  description = "Public IP of MongoDB instance (expected null/empty if private only)"
  value       = module.compute.mongodb_public_ip
}

output "mongodb_private_ip" {
  description = "Private IP of MongoDB instance"
  value       = module.compute.mongodb_private_ip
}

output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = module.alb.alb_dns_name
}

output "nat_gateway_public_ip" {
  description = "Public IP attached to NAT Gateway used by private subnet (MongoDB)"
  value       = module.network.nat_gateway_public_ip
}
