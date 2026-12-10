resource "aws_launch_template" "wordpress" {
  name          = "${var.project_name}-wordpress-lt"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.keypair

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.wordpress.id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("wordpress.sh")

  tags = {
    Name        = "${var.project_name}-wordpress-lt"
    Environment = var.environment
  }
}

resource "aws_autoscaling_group" "wordpress" {
  name                = "${var.project_name}-wordpress-asg"
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = [aws_subnet.private[2].id, aws_subnet.private[3].id]

  launch_template {
    id      = aws_launch_template.wordpress.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.wordpress_tg.arn]

  tag {
    key                 = "Name"
    value               = "${var.project_name}-wordpress"
    propagate_at_launch = true
  }
}

resource "aws_launch_template" "tooling" {
  name          = "${var.project_name}-tooling-lt"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.keypair

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.tooling.id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("tooling.sh")

  tags = {
    Name        = "${var.project_name}-tooling-lt"
    Environment = var.environment
  }
}

resource "aws_autoscaling_group" "tooling" {
  name                = "${var.project_name}-tooling-asg"
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = [aws_subnet.private[2].id, aws_subnet.private[3].id]

  launch_template {
    id      = aws_launch_template.tooling.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.tooling_tg.arn]

  tag {
    key                 = "Name"
    value               = "${var.project_name}-tooling"
    propagate_at_launch = true
  }
}
