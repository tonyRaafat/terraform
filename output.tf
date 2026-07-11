output "default_vpc_id" {
  value = data.aws_vpc.default_vpc.id
}

output "default_subnet_id" {
  value = data.aws_subnet.default_subnet.id
}

output "ami_id" {
  value = data.aws_ami.ubuntu_ami.id
}

output "jenkins_instance_id" {
  value = module.jenkins_server.instance_id
}

output "jenkins_instance_public_ip" {
  value = module.jenkins_server.instance_public_ip
}

output "jenkins_instance_dns" {
  value = module.jenkins_server.instance_dns
}

output "node_instance_id" {
  value = module.node_server.instance_id
}

output "node_instance_public_ip" {
  value = module.node_server.instance_public_ip
}

output "node_instance_dns" {
  value = module.node_server.instance_dns
}

output "jenkins_security_group_id" {
  value = module.jenkins_security_group.security_group_id
}


output "node_security_group_id" {
  value = module.node_security_group.security_group_id
}
