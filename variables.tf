variable "instance_type" {
  type        = string
  description = "EC2 instance type for the web server"
  default     = "t2.micro"
}

variable "environment" {
  type        = string
  description = "Environment name"
  default     = "dev"
}

variable "region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}
variable "my_ip" {
  type        = string
  description = "Your IP address for security group"
  default     = "41.238.241.220/32"
}

variable "cidr_ipv4_open_to_all" {
  type        = string
  description = "CIDR block opening all traffic"
  default     = "0.0.0.0/0"
}
