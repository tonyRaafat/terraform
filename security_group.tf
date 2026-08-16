module "node_security_group" {
  source = "./modules/security-groups"
  vpc_id = data.aws_vpc.default_vpc.id
  ingress_rules = {
    ssh = {
      ip_protocol = "tcp"
      from_port   = 22
      to_port     = 22
      cidr_ipv4   = var.my_ip
    }
    node_port = {
      ip_protocol = "tcp"
      from_port   = 3000
      to_port     = 3000
      cidr_ipv4   = var.cidr_ipv4_open_to_all
    }
  }
  name        = "node"
  description = "Security group for node application server"
}

module "logging_security_group" {
  source = "./modules/security-groups"
  vpc_id = data.aws_vpc.default_vpc.id
  ingress_rules = {
    ssh = {
      ip_protocol = "tcp"
      from_port   = 22
      to_port     = 22
      cidr_ipv4   = var.my_ip
    }
    grafana = {
      ip_protocol = "tcp"
      from_port   = 3000
      to_port     = 3000
      cidr_ipv4   = var.cidr_ipv4_open_to_all
    }
    loki = {
      ip_protocol = "tcp"
      from_port   = 3100
      to_port     = 3100
      cidr_ipv4   = var.cidr_ipv4_open_to_all
    }
  }
  name        = "logging"
  description = "Security group for Loki + Grafana logging server"
}
