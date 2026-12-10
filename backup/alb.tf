# External ALB
resource "aws_lb" "ext_alb" {
  name               = "${var.project_name}-ext-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.ext_alb.id]
  subnets            = [aws_subnet.public[0].id, aws_subnet.public[1].id]

  tags = {
    Name        = "${var.project_name}-ext-alb"
    Environment = var.environment
  }
}

resource "aws_lb_target_group" "nginx_tg" {
  name     = "${var.project_name}-nginx-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    path                = "/healthstatus"
    protocol            = "HTTP"
    interval            = 10
    timeout             = 5
    healthy_threshold   = 5
    unhealthy_threshold = 2
  }

  tags = {
    Name        = "${var.project_name}-nginx-tg"
    Environment = var.environment
  }
}

resource "aws_lb_listener" "ext_alb_listener" {
  load_balancer_arn = aws_lb.ext_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nginx_tg.arn
  }
}

# Internal ALB
resource "aws_lb" "int_alb" {
  name               = "${var.project_name}-int-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.int_alb.id]
  subnets            = [aws_subnet.private[0].id, aws_subnet.private[1].id]

  tags = {
    Name        = "${var.project_name}-int-alb"
    Environment = var.environment
  }
}

resource "aws_lb_target_group" "wordpress_tg" {
  name     = "${var.project_name}-wordpress-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    path                = "/healthstatus"
    protocol            = "HTTP"
    interval            = 10
    timeout             = 5
    healthy_threshold   = 5
    unhealthy_threshold = 2
  }

  tags = {
    Name        = "${var.project_name}-wordpress-tg"
    Environment = var.environment
  }
}

resource "aws_lb_target_group" "tooling_tg" {
  name     = "${var.project_name}-tooling-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    path                = "/healthstatus"
    protocol            = "HTTP"
    interval            = 10
    timeout             = 5
    healthy_threshold   = 5
    unhealthy_threshold = 2
  }

  tags = {
    Name        = "${var.project_name}-tooling-tg"
    Environment = var.environment
  }
}

resource "aws_lb_listener" "int_alb_listener" {
  load_balancer_arn = aws_lb.int_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.wordpress_tg.arn
  }
}

resource "aws_lb_listener_rule" "tooling_rule" {
  listener_arn = aws_lb_listener.int_alb_listener.arn
  priority     = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tooling_tg.arn
  }

  condition {
    host_header {
      values = ["tooling.${var.project_name}.com"]
    }
  }
}
