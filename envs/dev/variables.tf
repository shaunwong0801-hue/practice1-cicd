variable "project" {
  description = "The project name"
  type        = string
  default     = "practice1-cicd"
}

variable "env" {
  description = "The environment name"
  type        = string

   validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "env must be dev or prod."
  }
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "subnet_cidrs" {
  description = "A list of CIDR blocks for the subnets"
  type        = list(string)
}

variable "photo_key" {
  description = "The key of the photo in the S3 bucket"
  type        = string
  default     = "eliza.jpg"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}