output "ext_alb_sg_id" {
  value = aws_security_group.ext_alb.id
}

output "bastion_sg_id" {
  value = aws_security_group.bastion.id
}

output "nginx_sg_id" {
  value = aws_security_group.nginx.id
}

output "int_alb_sg_id" {
  value = aws_security_group.int_alb.id
}

output "wordpress_sg_id" {
  value = aws_security_group.wordpress.id
}

output "tooling_sg_id" {
  value = aws_security_group.tooling.id
}

output "rds_sg_id" {
  value = aws_security_group.rds.id
}
