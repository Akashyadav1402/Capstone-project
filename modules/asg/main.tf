# Launch Template - Private ASG

resource "aws_launch_template" "lt_private" {
  name          = "${var.project_name}-private-tpl"
  image_id      = var.ami
  instance_type = var.cpu
  key_name      = var.key_name

  vpc_security_group_ids = [var.client_sg_id]
  tags = {
    Name = "${var.project_name}-private-tpl"
  }
}


# Auto Scaling Group - Private Subnets

resource "aws_autoscaling_group" "asg_private" {
  name                      = "${var.project_name}-private-asg"
  max_size                  = var.max_size
  min_size                  = var.min_size
  desired_capacity          = var.desired_cap
  health_check_grace_period = 300
  health_check_type         = var.asg_health_check_type
  vpc_zone_identifier       = [var.pri_sub_3a_id, var.pri_sub_4b_id] # Private subnets
  target_group_arns         = [var.private_tg_arn] # ALB target group for private instances

  enabled_metrics = [
    "GroupMinSize",
    "GroupMaxSize",
    "GroupDesiredCapacity",
    "GroupInServiceInstances",
    "GroupTotalInstances"
  ]
  metrics_granularity = "1Minute"

  launch_template {
    id      = aws_launch_template.lt_private.id
    version = aws_launch_template.lt_private.latest_version
  }
}

# Scale-up policy for Private ASG
resource "aws_autoscaling_policy" "scale_up_private" {
  name                   = "${var.project_name}-private-asg-scale-up"
  autoscaling_group_name = aws_autoscaling_group.asg_private.name
  adjustment_type        = "ChangeInCapacity"
  scaling_adjustment     = 1
  cooldown               = 300
  policy_type            = "SimpleScaling"
}


# Launch Template - Public ASG

resource "aws_launch_template" "lt_public" {
  name          = "${var.project_name}-public-tpl"
  image_id      = var.ami
  instance_type = var.cpu
  key_name      = var.key_name

  vpc_security_group_ids = [var.client_sg_id]
  tags = {
    Name = "${var.project_name}-public-tpl"
  }
}


# Auto Scaling Group - Public Subnets

resource "aws_autoscaling_group" "asg_public" {
  name                      = "${var.project_name}-public-asg"
  max_size                  = var.max_size
  min_size                  = var.min_size
  desired_capacity          = var.desired_cap
  health_check_grace_period = 300
  health_check_type         = var.asg_health_check_type
  vpc_zone_identifier       = [var.pub_sub_1a_id, var.pub_sub_2b_id] # Public subnets
  target_group_arns         = [var.public_tg_arn] # ALB target group for public instances

  enabled_metrics = [
    "GroupMinSize",
    "GroupMaxSize",
    "GroupDesiredCapacity",
    "GroupInServiceInstances",
    "GroupTotalInstances"
  ]
  metrics_granularity = "1Minute"

  launch_template {
    id      = aws_launch_template.lt_public.id
    version = aws_launch_template.lt_public.latest_version
  }
}

# Scale-up policy for Public ASG
resource "aws_autoscaling_policy" "scale_up_public" {
  name                   = "${var.project_name}-public-asg-scale-up"
  autoscaling_group_name = aws_autoscaling_group.asg_public.name
  adjustment_type        = "ChangeInCapacity"
  scaling_adjustment     = 1
  cooldown               = 300
  policy_type            = "SimpleScaling"
}
