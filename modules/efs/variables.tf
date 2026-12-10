variable "project_name" {
  description = "Project name used for tagging"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for EFS mount targets"
  type        = list(string)
}

variable "wordpress_sg_id" {
  description = "Security group ID for EFS mount targets"
  type        = string
}

variable "efs_backup_policy" {
  description = "EFS backup policy status"
  type        = string
  default     = "DISABLED"
}
