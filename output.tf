output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = aws_subnet.private[*].id
}

output "web_instance_public_ip" {
  description = "Public IPv4 address of the Apache EC2 instance"
  value       = aws_instance.web.public_ip
}

output "redis_instance_private_ip" {
  description = "Private IPv4 address of the Redis instance"
  value       = aws_instance.redis.private_ip
}

output "load_balancer_dns_name" {
  description = "DNS name of the application load balancer"
  value       = aws_lb.main.dns_name
}

output "web_private_key_pem" {
  description = "Private SSH key for the web instance; protect this secret"
  value       = tls_private_key.web.private_key_openssh
  sensitive   = true
}