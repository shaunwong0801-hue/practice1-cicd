variable "project" {
    description = "The project name"
    type        = string
  
}

variable "env" {
    description = "The environment name"
    type        = string
}

variable "vpc_id" {
    description = "The ID of the VPC"
    type        = string
}

variable "s3_prefix_list_id" {
    description = "The prefix list ID of the S3 VPC endpoint"
    type        = string
  
}