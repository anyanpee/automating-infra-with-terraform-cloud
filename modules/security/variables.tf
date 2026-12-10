variable "project_name" {
  description = "Project name used for tagging"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID to attach security groups to"
  type        = string
}

variable "bastion_allowed_cidr" {
  description = "CIDR block allowed to SSH into bastion host"
  type        = string
}

variable "enable_ssh_access" {
  description = "Whether to enable SSH access on app security groups"
  type        = bool
  default     = true
}

variable "alb_ingress_ports" {
  description = "Map of ingress ports for ALB security groups"
  type        = map(number)
  default = {
    http  = 80
    https = 443
  }
}
