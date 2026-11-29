variable "name" {
  description = "Name prefix (<project>-<environment>)."
  type        = string
}

variable "private_subnet_ids" {
  description = "Private app subnet IDs for the ASG."
  type        = list(string)
}

variable "app_sg_id" {
  description = "App security group ID."
  type        = string
}

variable "instance_profile" {
  description = "IAM instance profile name."
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group ARN."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Minimum number of instances."
  type        = number
  default     = 2

  validation {
    condition     = var.min_size >= 2
    error_message = "min_size must be at least 2 (high availability)."
  }
}

variable "max_size" {
  description = "Maximum number of instances."
  type        = number
  default     = 4
}
