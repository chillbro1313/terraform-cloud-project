variable "name" {
  description = "Name prefix (<project>-<environment>)."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the security groups are created."
  type        = string
}
