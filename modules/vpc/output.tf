output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of the VPC"
}
# Read in envs/dev/main.tf because of vpc_id,
# then passed to the security module's "vpc_id" input.

output "subnet_ids" {
  value       = aws_subnet.private[*].id
  description = "The IDs of the private subnets"
  
}

output "s3_prefix_list_id" {
  value       = aws_vpc_endpoint.s3.prefix_list_id
  description = "The prefix list ID of the S3 VPC endpoint"
}