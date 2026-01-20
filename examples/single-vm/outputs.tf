output "vm_id" {
  value       = module.web_server.vm_id
  description = "The ID of the created VM"
}

output "ip_address" {
  value       = module.web_server.ip_address
  description = "The IP address of the created VM"
}
