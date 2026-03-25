variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "week9-asg"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_1_cidr" {
  description = "First public subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_2_cidr" {
  description = "Second public subnet CIDR"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["eu-west-1a", "eu-west-1b"]
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "asg_min_size" {
  description = "Minimum instances in ASG"
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Maximum instances in ASG"
  type        = number
  default     = 10
}

variable "asg_desired_capacity" {
  description = "Desired instances (starting point)"
  type        = number
  default     = 2
}

variable "scale_up_threshold" {
  description = "CPU % to scale out"
  type        = number
  default     = 70
}

variable "scale_down_threshold" {
  description = "CPU % to scale in"
  type        = number
  default     = 30
}

variable "health_check_grace_period" {
  description = "Health check grace period (seconds)"
  type        = number
  default     = 300
}

variable "health_check_type" {
  description = "Health check type (ELB or EC2)"
  type        = string
  default     = "ELB"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "learning"
}