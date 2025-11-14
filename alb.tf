resource "aws_alb" "alb" {
    name = "my-alb"
    internal = false
    load_balancer_type = "application"
    subnets = [
        aws_subnet.private-subnet-a.id,
        aws_subnet.private-subnet-b.id 
    ]
    security_groups = [aws_security_group.alb_sg.id]
    tags = {
        Name = "my-alb"
    }
  
}
resource "aws_alb_target_group" "target" {
    name = "my-targets"
    port = 80
    protocol = "HTTP"
    vpc_id = aws_vpc.vpc.id
    health_check {
        path = "/"
        port = "80"
        protocol = "HTTP"
        interval = 30
        timeout = 5
        healthy_threshold = 5
        unhealthy_threshold = 2
    }
    tags = {
        Name = "my-target-group"
    }
  
}
resource "aws_alb_listener" "listener" {
    load_balancer_arn = aws_alb.alb.arn
    port = "80"
    protocol = "HTTP"
    default_action {
        type = "forward"
        target_group_arn = aws_alb_target_group.target.arn
    }
}