variable "instance_type" {
  description = "EC2 instance type for the compute resource"
  type        = string
  default     = "t3.micro"

  validation {
    condition     = can(regex("^t[23]\\.micro$", var.instance_type))
    error_message = "Instance type must be t2.micro or t3.micro."
  }
}
