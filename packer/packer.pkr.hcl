packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.0"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

# ─── Variables ────────────────────────────────────────────────────────────────

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "base_ami" {
  type        = string
  description = "Amazon Linux 2 base AMI"
  default     = "ami-0583d8c7a9c35822c"
}

variable "project_name" {
  type    = string
  default = "pbl"
}

variable "environment" {
  type    = string
  default = "dev"
}

# ─── Sources ──────────────────────────────────────────────────────────────────
# Each source block defines a separate AMI to build.
# They all share the same base AMI and instance type.

source "amazon-ebs" "nginx" {
  region        = var.region
  instance_type = var.instance_type
  source_ami    = var.base_ami

  ssh_username = "ec2-user"

  ami_name        = "${var.project_name}-nginx-${var.environment}-{{timestamp}}"
  ami_description = "Custom Nginx AMI for ${var.project_name} ${var.environment}"

  tags = {
    Name        = "${var.project_name}-nginx-ami"
    Environment = var.environment
    Project     = var.project_name
    BuildDate   = "{{timestamp}}"
    Role        = "nginx"
  }
}

source "amazon-ebs" "wordpress" {
  region        = var.region
  instance_type = var.instance_type
  source_ami    = var.base_ami

  ssh_username = "ec2-user"

  ami_name        = "${var.project_name}-wordpress-${var.environment}-{{timestamp}}"
  ami_description = "Custom WordPress AMI for ${var.project_name} ${var.environment}"

  tags = {
    Name        = "${var.project_name}-wordpress-ami"
    Environment = var.environment
    Project     = var.project_name
    BuildDate   = "{{timestamp}}"
    Role        = "wordpress"
  }
}

source "amazon-ebs" "tooling" {
  region        = var.region
  instance_type = var.instance_type
  source_ami    = var.base_ami

  ssh_username = "ec2-user"

  ami_name        = "${var.project_name}-tooling-${var.environment}-{{timestamp}}"
  ami_description = "Custom Tooling AMI for ${var.project_name} ${var.environment}"

  tags = {
    Name        = "${var.project_name}-tooling-ami"
    Environment = var.environment
    Project     = var.project_name
    BuildDate   = "{{timestamp}}"
    Role        = "tooling"
  }
}

# ─── Builds ───────────────────────────────────────────────────────────────────
# Each build block ties a source to its provisioning scripts.

build {
  name    = "nginx"
  sources = ["source.amazon-ebs.nginx"]

  provisioner "shell" {
    script = "scripts/install_nginx.sh"
  }
}

build {
  name    = "wordpress"
  sources = ["source.amazon-ebs.wordpress"]

  provisioner "shell" {
    script = "scripts/install_wordpress.sh"
  }
}

build {
  name    = "tooling"
  sources = ["source.amazon-ebs.tooling"]

  provisioner "shell" {
    script = "scripts/install_tooling.sh"
  }
}
