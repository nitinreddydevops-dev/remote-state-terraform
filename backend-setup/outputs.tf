output "bucket_name" {
  value = aws_s3_bucket.nitin-terraform-state-bucket.id
}

output "table_name" {
  value = aws_dynamodb_table.lock_table.name
}
