resource "aws_iam_role" "ec2_role" {
  name = "${var.project_name}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-ec2-role"
    Environment = var.environment
  }
}

resource "aws_iam_role_policy_attachment" "ssm_policy" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role_policy_attachment" "s3_policy" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.project_name}-ec2-profile"
  role = aws_iam_role.ec2_role.name

  tags = {
    Name        = "${var.project_name}-ec2-profile"
    Environment = var.environment
  }
}

resource "aws_launch_template" "bastion" {
  name          = "${var.project_name}-bastion-lt"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.keypair

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [var.bastion_sg_id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("${path.module}/bastion.sh")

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
  vpc_zone_identifier = var.public_subnet_ids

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
    security_groups             = [var.nginx_sg_id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("${path.module}/nginx.sh")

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
  vpc_zone_identifier = var.public_subnet_ids

  launch_template {
    id      = aws_launch_template.nginx.id
    version = "$Latest"
  }

  target_group_arns = [var.nginx_tg_arn]

  tag {
    key                 = "Name"
    value               = "${var.project_name}-nginx"
    propagate_at_launch = true
  }
}

resource "aws_launch_template" "wordpress" {
  name          = "${var.project_name}-wordpress-lt"
  image_id      = var.ami
  instance_type = var.instance_type
  key_name      = var.keypair

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [var.wordpress_sg_id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("${path.module}/wordpress.sh")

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
  vpc_zone_identifier = var.private_subnet_ids

  launch_template {
    id      = aws_launch_template.wordpress.id
    version = "$Latest"
  }

  target_group_arns = [var.wordpress_tg_arn]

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
    security_groups             = [var.tooling_sg_id]
  }

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_profile.name
  }

  user_data = filebase64("${path.module}/tooling.sh")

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
  vpc_zone_identifier = var.private_subnet_ids

  launch_template {
    id      = aws_launch_template.tooling.id
    version = "$Latest"
  }

  target_group_arns = [var.tooling_tg_arn]

  tag {
    key                 = "Name"
    value               = "${var.project_name}-tooling"
    propagate_at_launch = true
  }
}
