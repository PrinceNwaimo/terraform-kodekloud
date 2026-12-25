output "KKE_bucket_name" {
  description = "Name of the created S3 bucket"
  value       = aws_s3_bucket.nautilus_lifecycle.bucket
}