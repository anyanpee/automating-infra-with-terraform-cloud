variable "project_name" {
  description = "Project name used for tagging"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "ami" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "keypair" {
  description = "Key pair name for EC2 instances"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for bastion and nginx ASGs"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for wordpress and tooling ASGs"
  type        = list(string)
}

variable "bastion_sg_id" {
  description = "Security group ID for bastion"
  type        = string
}

variable "nginx_sg_id" {
  description = "Security group ID for nginx"
  type        = string
}

variable "wordpress_sg_id" {
  description = "Security group ID for wordpress"
  type        = string
}

variable "tooling_sg_id" {
  description = "Security group ID for tooling"
  type        = string
}

variable "nginx_tg_arn" {
  description = "Target group ARN for nginx"
  type        = string
}

variable "wordpress_tg_arn" {
  description = "Target group ARN for wordpress"
  type        = string
}

variable "tooling_tg_arn" {
  description = "Target group ARN for tooling"
  type        = string
}
