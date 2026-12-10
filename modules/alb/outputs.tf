output "ext_alb_dns_name" {
  value = aws_lb.ext_alb.dns_name
}

output "int_alb_dns_name" {
  value = aws_lb.int_alb.dns_name
}

output "nginx_tg_arn" {
  value = aws_lb_target_group.nginx_tg.arn
}

output "wordpress_tg_arn" {
  value = aws_lb_target_group.wordpress_tg.arn
}

output "tooling_tg_arn" {
  value = aws_lb_target_group.tooling_tg.arn
}
