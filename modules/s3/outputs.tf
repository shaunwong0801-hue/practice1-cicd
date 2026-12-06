output "bucket_name" {
   value       = aws_s3_bucket.photo.bucket
   description = "The name of the S3 bucket for storing Terraform state"
}

output "bucket_arn" {
   value       = aws_s3_bucket.photo.arn
   description = "The ARN of the S3 bucket for storing Terraform state"
}