# PUBLIC ALB

# Create Application Load Balancer in public subnets
resource "aws_lb" "public_alb" {
  name               = "${var.project_name}-public-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.alb_sg_id]
  subnets            = [var.pub_sub_1a_id, var.pub_sub_2b_id]
  enable_deletion_protection = false

  tags = {
    Name = "${var.project_name}-public-alb"
  }
}

# Create target group for public ALB
resource "aws_lb_target_group" "public_tg" {
  name        = "${var.project_name}-public-tg"
  target_type = "instance"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id

  health_check {
    enabled             = true
    interval            = 300
    path                = "/"
    timeout             = 60
    matcher             = 200
    healthy_threshold   = 2
    unhealthy_threshold = 5
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Create listener for public ALB on port 80
resource "aws_lb_listener" "public_listener" {
  load_balancer_arn = aws_lb.public_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.public_tg.arn
  }
}


# PRIVATE ALB

# Create Application Load Balancer in private subnets
resource "aws_lb" "private_alb" {
  name               = "${var.project_name}-private-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [var.alb_sg_id]
  subnets            = [var.pri_sub_3a_id, var.pri_sub_4b_id]
  enable_deletion_protection = false

  tags = {
    Name = "${var.project_name}-private-alb"
  }
}

# Create target group for private ALB
resource "aws_lb_target_group" "private_tg" {
  name        = "${var.project_name}-private-tg"
  target_type = "instance"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id

  health_check {
    enabled             = true
    interval            = 300
    path                = "/"
    timeout             = 60
    matcher             = 200
    healthy_threshold   = 2
    unhealthy_threshold = 5
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Create listener for private ALB on port 80
resource "aws_lb_listener" "private_listener" {
  load_balancer_arn = aws_lb.private_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.private_tg.arn
  }
}
