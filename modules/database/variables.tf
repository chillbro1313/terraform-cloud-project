variable "name" {
  description = "Name prefix (<project>-<environment>)."
  type        = string
}

variable "db_subnet_ids" {
  description = "Private DB subnet IDs."
  type        = list(string)
}

variable "db_sg_id" {
  description = "DB security group ID."
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "multi_az" {
  description = "Enable Multi-AZ (costs more, keep false in dev)."
  type        = bool
  default     = false
}
