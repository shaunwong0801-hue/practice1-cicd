variable "env" {
  description = "The environment name"
  type        = string
}

variable "project" {
  description = "The project name"
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "subnet_cidrs" {
  description = "A list of CIDR blocks for the subnets"
  type        = list(string)
}

variable "azs" {
  description = "A list of availability zones for the subnets"
  type        = list(string)
}

variable "region" {
  description = "The AWS region"
  type        = string
}