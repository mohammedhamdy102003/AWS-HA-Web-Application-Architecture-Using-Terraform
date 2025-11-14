data "template_file" "user_data" {
  template = <<-EOF
              #!/bin/bash
              yum update -y || apt-get update -y
              # install python3 if not present
              if command -v yum >/dev/null 2>&1; then
                yum install -y python3
              else
                apt-get update -y
                apt-get install -y python3
              fi

              # create simple web page
              mkdir -p /var/www
              echo "Hello from $(hostname) - $(curl -s http://169.254.169.254/latest/meta-data/instance-id)" > /var/www/index.html

              # start simple HTTP server on port 80
              nohup python3 -m http.server 80 --directory /var/www &> /var/log/simple_web.log &
              EOF
}

resource "aws_launch_template" "app_lt" {
  name_prefix   = "app-lt-"
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_instance_profile.name
  }

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.app_sg.id]
  }

  user_data = base64encode(data.template_file.user_data.rendered)

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "asg-app-instance"
    }
  }
}
