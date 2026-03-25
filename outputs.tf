output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "IDs of the public subnets"
  value       = [aws_subnet.public_1.id, aws_subnet.public_2.id]
}

output "autoscaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.web_servers.name
}

output "autoscaling_group_arn" {
  description = "ARN of the Auto Scaling Group"
  value       = aws_autoscaling_group.web_servers.arn
}

output "autoscaling_capacity" {
  description = "Auto Scaling Group capacity settings"
  value = {
    min     = aws_autoscaling_group.web_servers.min_size
    max     = aws_autoscaling_group.web_servers.max_size
    desired = aws_autoscaling_group.web_servers.desired_capacity
  }
}

output "load_balancer_dns" {
  description = "DNS name of the ALB"
  value       = aws_lb.main.dns_name
}

output "load_balancer_arn" {
  description = "ARN of the ALB"
  value       = aws_lb.main.arn
}

output "target_group_arn" {
  description = "ARN of the Target Group"
  value       = aws_lb_target_group.web_servers.arn
}

output "cloudwatch_alarms" {
  description = "CloudWatch alarm names"
  value = {
    high_cpu = aws_cloudwatch_metric_alarm.high_cpu.alarm_name
    low_cpu  = aws_cloudwatch_metric_alarm.low_cpu.alarm_name
  }
}

output "scaling_policies" {
  description = "Scaling policy ARNs"
  value = {
    scale_up   = aws_autoscaling_policy.scale_up.arn
    scale_down = aws_autoscaling_policy.scale_down.arn
  }
}

output "launch_template_id" {
  description = "ID of the Launch Template"
  value       = aws_launch_template.web_servers.id
}

output "launch_template_version" {
  description = "Latest version of the Launch Template"
  value       = aws_launch_template.web_servers.latest_version
}

output "security_group_ids" {
  description = "Security group IDs"
  value = {
    web_servers   = aws_security_group.web_servers.id
    load_balancer = aws_security_group.load_balancer.id
  }
}

output "website_url" {
  description = "Full URL to access the website"
  value       = "http://${aws_lb.main.dns_name}"
}

output "scaling_thresholds" {
  description = "CPU thresholds for scaling"
  value = {
    scale_up_at   = "${var.scale_up_threshold}% CPU"
    scale_down_at = "${var.scale_down_threshold}% CPU"
  }
}

output "useful_commands" {
  description = "Useful AWS CLI commands"
  value = {
    check_asg_status          = "aws autoscaling describe-auto-scaling-groups --auto-scaling-group-names ${aws_autoscaling_group.web_servers.name} --region ${var.aws_region}"
    check_target_health       = "aws elbv2 describe-target-health --target-group-arn ${aws_lb_target_group.web_servers.arn} --region ${var.aws_region}"
    view_scaling_activities   = "aws autoscaling describe-scaling-activities --auto-scaling-group-name ${aws_autoscaling_group.web_servers.name} --max-records 20 --region ${var.aws_region}"
    check_alarms              = "aws cloudwatch describe-alarms --alarm-names ${aws_cloudwatch_metric_alarm.high_cpu.alarm_name} ${aws_cloudwatch_metric_alarm.low_cpu.alarm_name} --region ${var.aws_region}"
  }
}