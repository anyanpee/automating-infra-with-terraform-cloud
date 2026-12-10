output "bastion_asg_name" {
  value = aws_autoscaling_group.bastion.name
}

output "nginx_asg_name" {
  value = aws_autoscaling_group.nginx.name
}

output "wordpress_asg_name" {
  value = aws_autoscaling_group.wordpress.name
}

output "tooling_asg_name" {
  value = aws_autoscaling_group.tooling.name
}
