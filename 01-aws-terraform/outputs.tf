output "vpc_id" {
  description = "Created VPC ID."
  value       = aws_vpc.this.id
}

output "public_subnet_id" {
  description = "Public subnet ID."
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "Private subnet ID."
  value       = aws_subnet.private.id
}

output "optional_instance_id" {
  description = "EC2 instance ID, or null when instance creation is disabled."
  value       = try(aws_instance.demo[0].id, null)
}


