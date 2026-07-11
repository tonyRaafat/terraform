module "jenkins_security_group" {
  source = "./modules/security-groups"
  vpc_id = data.aws_vpc.default_vpc.id
  ingress_rules = {
    ssh = {
      ip_protocol = "tcp"
      from_port   = 22
      to_port     = 22
      cidr_ipv4   = var.my_ip
    },
    jenkins = {
      ip_protocol = "tcp"
      from_port   = 8080
      to_port     = 8080
      cidr_ipv4   = var.cidr_ipv4_open_to_all
    }
  }
  name        = "jenkins"
  description = "Security group for Jenkins server"
}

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
      from_port   = 3001
      to_port     = 3001
      cidr_ipv4   = var.cidr_ipv4_open_to_all
    }
  }
  name        = "node"
  description = "Security group for node application server"
}
