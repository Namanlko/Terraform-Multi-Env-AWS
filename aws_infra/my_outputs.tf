output "instance_ips" {
  description = "Public IPs of all EC2 instances created in this environment"
  value       = aws_instance.my-instance[*].public_ip
}

output "bucket_name" {
  description = "Name of the S3 bucket created in this environment"
  value       = aws_s3_bucket.my-bucket.bucket
}

output "table_name" {
  description = "Name of the DynamoDB table created in this environment"
  value       = aws_dynamodb_table.my-dynamo.name
}
