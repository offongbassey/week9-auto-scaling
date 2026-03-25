# AWS Configuration
aws_region = "eu-west-1"

# Project Settings
project_name = "week9-asg"
environment  = "learning"

# Network Configuration
vpc_cidr             = "10.0.0.0/16"
public_subnet_1_cidr = "10.0.1.0/24"
public_subnet_2_cidr = "10.0.2.0/24"
availability_zones   = ["eu-west-1a", "eu-west-1b"]

# Compute Configuration
instance_type = "t3.micro"

# Auto Scaling Configuration
asg_min_size         = 2
asg_max_size         = 10
asg_desired_capacity = 2

# Scaling Thresholds
scale_up_threshold   = 70
scale_down_threshold = 30

# Health Check Settings
health_check_grace_period = 300
health_check_type         = "ELB"