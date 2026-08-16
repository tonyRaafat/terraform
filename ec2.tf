module "node_app" {
  count              = 3
  source             = "./modules/ec2-instances"
  ami_id             = data.aws_ami.ubuntu_ami.id
  instance_type      = var.instance_type
  subnet_id          = data.aws_subnet.default_subnet.id
  key_name           = aws_key_pair.jenkins_key.key_name
  security_group_ids = [module.node_security_group.security_group_id]
  tags = {
    Name        = "node-server-${count.index + 1}"
    Environment = var.environment
    Role        = "nodejs-app"
  }
  associate_public_ip_address = true
  user_data = templatefile("${path.module}/scripts/app.sh", {
    INSTANCE_ID     = format("app%02d", count.index + 1)
    LOKI_PRIVATE_IP = module.logging_server.instance_private_ip
  })
}

module "logging_server" {
  source             = "./modules/ec2-instances"
  ami_id             = data.aws_ami.ubuntu_ami.id
  instance_type      = var.instance_type
  subnet_id          = data.aws_subnet.default_subnet.id
  key_name           = aws_key_pair.jenkins_key.key_name
  security_group_ids = [module.logging_security_group.security_group_id]
  tags = {
    Name        = "logging-server"
    Environment = var.environment
    Role        = "loki-grafana"
  }
  associate_public_ip_address = true
  user_data                   = file("${path.module}/scripts/logging.sh")
}
