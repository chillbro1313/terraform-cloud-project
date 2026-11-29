output "vpc_id" {
  description = "VPC ID."
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs (ALB)."
  value       = [for s in aws_subnet.public : s.id]
}

output "app_subnet_ids" {
  description = "Private app subnet IDs."
  value       = [for s in aws_subnet.app : s.id]
}

output "db_subnet_ids" {
  description = "Private DB subnet IDs."
  value       = [for s in aws_subnet.db : s.id]
}
