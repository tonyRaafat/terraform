module "jenkins_server" {
  source             = "./modules/ec2-instances"
  ami_id             = data.aws_ami.ubuntu_ami.id
  instance_type      = var.instance_type
  subnet_id          = data.aws_subnet.default_subnet.id
  key_name           = aws_key_pair.jenkins_key.key_name
  security_group_ids = [module.jenkins_security_group.security_group_id]
  tags = {
    Name        = "jenkins-server"
    Environment = var.environment
  }
  associate_public_ip_address = true
  user_data                   = file("./scripts/install-jenkins.sh")
}

module "node_server" {
  source             = "./modules/ec2-instances"
  ami_id             = data.aws_ami.ubuntu_ami.id
  instance_type      = var.instance_type
  subnet_id          = data.aws_subnet.default_subnet.id
  key_name           = aws_key_pair.jenkins_key.key_name
  security_group_ids = [module.node_security_group.security_group_id]
  tags = {
    Name        = "node-server"
    Environment = var.environment
  }
  associate_public_ip_address = true
  user_data                   = file("./scripts/install-nodejs.sh")
}