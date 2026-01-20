# Configure Proxmox provider
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "~> 3.0"
    }
  }
}

provider "proxmox" {
  pm_api_url      = var.proxmox_api_url
  pm_tls_insecure = true
  pm_user         = var.proxmox_user
  pm_password     = var.proxmox_password
}

# Deploy multiple VMs using the module
module "web_server" {
  source = "../../"

  name        = "web-01"
  target_node = var.proxmox_node
  cores       = 2
  memory      = 4096
  disk_size   = "30G"
  ip_address  = "192.168.2.10"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

module "database_server" {
  source = "../../"

  name        = "db-01"
  target_node = var.proxmox_node
  cores       = 4
  memory      = 8192
  disk_size   = "100G"
  ip_address  = "192.168.2.11"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

module "app_server" {
  source = "../../"

  name        = "app-01"
  target_node = var.proxmox_node
  cores       = 2
  memory      = 4096
  disk_size   = "50G"
  ip_address  = "192.168.2.12"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}
