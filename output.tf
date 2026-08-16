output "node_app_public_ips" {
  value = module.node_app[*].instance_public_ip
}

output "node_app_public_dns" {
  value = module.node_app[*].instance_dns
}

output "logging_server_public_ip" {
  value = module.logging_server.instance_public_ip
}

output "logging_server_dns" {
  value = module.logging_server.instance_dns
}

output "grafana_url" {
  value = "http://${module.logging_server.instance_public_ip}:3000"
}

output "loki_url" {
  value = "http://${module.logging_server.instance_public_ip}:3100"
}
