variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}
variable "my_ip_cidr" {
  description = "Current public IPv4 in CIDR form"
  type        = string
  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0))
    error_message = "Use an IPv4 CIDR such as 203.0.113.10/32."
  }
}
variable "key_name" {
  description = "Existing EC2 key-pair name used for SSH"
  type        = string
}
