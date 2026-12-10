resource "aws_launch_template" "bastion" {
  name          = "${var.project_name}-bastion-lt"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.keypair

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.bastion.id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("bastion.sh")

  tags = {
    Name        = "${var.project_name}-bastion-lt"
    Environment = var.environment
  }
}

resource "aws_autoscaling_group" "bastion" {
  name                = "${var.project_name}-bastion-asg"
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = [aws_subnet.public[0].id, aws_subnet.public[1].id]

  launch_template {
    id      = aws_launch_template.bastion.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.project_name}-bastion"
    propagate_at_launch = true
  }
}

resource "aws_launch_template" "nginx" {
  name          = "${var.project_name}-nginx-lt"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.keypair

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.nginx.id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("nginx.sh")

  tags = {
    Name        = "${var.project_name}-nginx-lt"
    Environment = var.environment
  }
}

resource "aws_autoscaling_group" "nginx" {
  name                = "${var.project_name}-nginx-asg"
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2
  vpc_zone_identifier = [aws_subnet.public[0].id, aws_subnet.public[1].id]

  launch_template {
    id      = aws_launch_template.nginx.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.nginx_tg.arn]

  tag {
    key                 = "Name"
    value               = "${var.project_name}-nginx"
    propagate_at_launch = true
  }
}
