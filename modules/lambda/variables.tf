variable "project" {
  description = "The project name"
  type        = string
}

variable "env" {

    type = string
  
}

variable "bucket_arn" {
  description = "The ARN of the S3 bucket for storing Terraform state"
  type        = string
}

variable "source_dir" {
  description = "Folder containing app.py"
  type        = string
}

variable "bucket_name" {
  type = string
}

variable "photo_key" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
}

