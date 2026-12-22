resource "aws_lb" "main" {
  name               = "terraform-alb"
  internal           = false
  load_balancer_type = "application"
 
  security_groups = [
    var.alb_sg_id
  ]
 
  subnets = var.subnet_ids
 
  tags = {
    Name = "terraform-alb"
  }
}
 
 
resource "aws_lb_target_group" "app" {
  name     = "terraform-target-group"
  port     = 80
  protocol = "HTTP"
 
  vpc_id = var.vpc_id
 
  health_check {
    enabled  = true
    path     = "/"
    protocol = "HTTP"
  }
 
  tags = {
    Name = "terraform-target-group"
  }
}
 
 
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
 
  port     = 80
  protocol = "HTTP"
 
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}
