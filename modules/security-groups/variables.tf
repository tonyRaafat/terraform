variable "name" {
  type = string
  description = "Name of the security group"
}

variable "description" {
  type = string
  description = "Description of the security group"
  default = "Security group for Jenkins server"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for the security group"
}

variable "ingress_rules" {
    type        = map(object({
        cidr_ipv4 = string
        from_port = number
        to_port   = number
        ip_protocol = string
    }))
    description = "Ingress rule for the security group"
}