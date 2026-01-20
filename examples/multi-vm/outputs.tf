output "web_server" {
  value = {
    vm_id      = module.web_server.vm_id
    ip_address = module.web_server.ip_address
  }
  description = "Web server details"
}

output "database_server" {
  value = {
    vm_id      = module.database_server.vm_id
    ip_address = module.database_server.ip_address
  }
  description = "Database server details"
}

output "app_server" {
  value = {
    vm_id      = module.app_server.vm_id
    ip_address = module.app_server.ip_address
  }
  description = "Application server details"
}
