resource "aws_autoscaling_group" "app_asg" {
  name                      = "app-asg"
  max_size                  = tostring(var.asg_max)
  min_size                  = tostring(var.asg_min)
  desired_capacity          = tostring(var.asg_desired)
  vpc_zone_identifier       = var.private_subnets   # instances in private subnets
  launch_template {
    id      = aws_launch_template.app_lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.my_tg.arn]  # غيّره لو اسم مختلف

  # Health check with ALB
  health_check_type         = "ELB"
  health_check_grace_period = 30

  # Replace instances gradually
  termination_policies = ["OldestInstance"]

  tags = [
    {
      key                 = "Name"
      value     = "asg-app-instance"
      propagate_at_launch = true
    }
  ]
}
