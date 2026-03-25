data "aws_ami" "ubuntu" {
  most_recent = true
  
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  
  owners = ["099720109477"]
}

resource "aws_launch_template" "web_servers" {
  name          = "${var.project_name}-launch-template"
  description   = "Launch template for web servers with auto-scaling"
  image_id      = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  
  vpc_security_group_ids = [aws_security_group.web_servers.id]
  
  user_data = base64encode(file("${path.module}/user-data.sh"))
  
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "optional"
  }
  
  monitoring {
    enabled = true
  }
  
  tag_specifications {
    resource_type = "instance"
    
    tags = {
      Name = "${var.project_name}-web-server"
    }
  }
  
  tag_specifications {
    resource_type = "volume"
    
    tags = {
      Name = "${var.project_name}-web-server-volume"
    }
  }
  
  tags = {
    Name = "${var.project_name}-launch-template"
  }
}