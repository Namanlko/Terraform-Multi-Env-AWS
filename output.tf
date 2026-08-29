output "dev_instance_ips" {
  description = "Public IPs of the dev environment EC2 instances"
  value       = module.dev-app.instance_ips
}

output "stg_instance_ips" {
  description = "Public IPs of the staging environment EC2 instances"
  value       = module.stg-app.instance_ips
}

output "prd_instance_ips" {
  description = "Public IPs of the production environment EC2 instances"
  value       = module.prd-app.instance_ips
}

output "dev_bucket_name" {
  value = module.dev-app.bucket_name
}

output "stg_bucket_name" {
  value = module.stg-app.bucket_name
}

output "prd_bucket_name" {
  value = module.prd-app.bucket_name
}

output "dev_table_name" {
  value = module.dev-app.table_name
}

output "stg_table_name" {
  value = module.stg-app.table_name
}

output "prd_table_name" {
  value = module.prd-app.table_name
}
