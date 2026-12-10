resource "aws_kms_key" "efs_key" {
  description             = "${var.project_name} EFS KMS key"
  deletion_window_in_days = 7

  tags = {
    Name        = "${var.project_name}-efs-kms-key"
    Environment = var.environment
  }
}

resource "aws_kms_alias" "efs_key_alias" {
  name          = "alias/${var.project_name}-efs-key"
  target_key_id = aws_kms_key.efs_key.key_id
}

resource "aws_efs_file_system" "efs" {
  encrypted  = true
  kms_key_id = aws_kms_key.efs_key.arn

  lifecycle_policy {
    transition_to_ia = "AFTER_30_DAYS"
  }

  tags = {
    Name        = "${var.project_name}-efs"
    Environment = var.environment
  }
}

resource "aws_efs_backup_policy" "efs_backup" {
  file_system_id = aws_efs_file_system.efs.id

  backup_policy {
    status = var.efs_backup_policy
  }
}

resource "aws_efs_mount_target" "efs_mt" {
  count           = 2
  file_system_id  = aws_efs_file_system.efs.id
  subnet_id       = aws_subnet.private[count.index].id
  security_groups = [aws_security_group.wordpress.id]
}
