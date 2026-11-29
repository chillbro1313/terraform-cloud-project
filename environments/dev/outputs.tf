output "alb_url" {
  description = "Public URL of the application."
  value       = "http://${module.load_balancer.alb_dns_name}"
}

output "db_endpoint" {
  description = "Private RDS endpoint."
  value       = module.database.db_endpoint
}

output "bucket_name" {
  description = "S3 bucket name."
  value       = module.storage.bucket_name
}
