resource "aws_launch_template" "app" {
  name_prefix = "terraform-app-"
 
  image_id = var.ami_id
 
  instance_type = var.instance_type
 
  vpc_security_group_ids = [
    var.ec2_sg_id
  ]
 
  user_data = base64encode(<<-EOF
    #!/bin/bash
 
    dnf install -y nginx
 
    systemctl enable nginx
    systemctl start nginx
 
    echo "<h1>Hello from Terraform ASG</h1>" > /usr/share/nginx/html/index.html
  EOF
  )
 
  tag_specifications {
    resource_type = "instance"
 
    tags = {
      Name = "terraform-asg-instance"
    }
  }
}
 
 
resource "aws_autoscaling_group" "app" {
  name = "terraform-asg"
 
  min_size         = 2
  desired_capacity = 2
  max_size         = 4
 
  vpc_zone_identifier = var.subnet_ids
 
  target_group_arns = [
    var.target_group_arn
  ]
 
  health_check_type = "ELB"
 
  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }
}
