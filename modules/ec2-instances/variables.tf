
variable "instance_type" {
  type        = string
  description = "EC2 instance type for the web server"
  default     = "t2.micro"
}

variable "key_name" {
  type        = string
  description = "Key pair name for SSH access"
}

variable "ami_id" {
  type        = string
  description = "AMI ID for the EC2 instance"
}
variable "subnet_id" {
  type        = string
  description = "Subnet ID for the EC2 instance"
}

variable "security_group_ids" {
  type        = list(string)
  description = "List of security group IDs for the EC2 instance"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the EC2 instance"
}

variable "user_data" {
  type        = string
  description = "User data script for the EC2 instance"
}
variable "associate_public_ip_address" {
  type        = bool
  description = "Whether to associate a public IP address with the EC2 instance"
  default     = true
}