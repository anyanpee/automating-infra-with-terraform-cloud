variable "project_name" {
  description = "Project name used for tagging"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for external ALB"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for internal ALB"
  type        = list(string)
}

variable "ext_alb_sg_id" {
  description = "Security group ID for external ALB"
  type        = string
}

variable "int_alb_sg_id" {
  description = "Security group ID for internal ALB"
  type        = string
}
