variable "name" {
  description = "Name prefix (<project>-<environment>)."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC (must be a /16)."
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0)) && endswith(var.vpc_cidr, "/16")
    error_message = "vpc_cidr must be a valid /16 CIDR block."
  }
}
