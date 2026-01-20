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

# ============================================================================
# Control Plane Nodes (Masters)
# ============================================================================

module "master_01" {
  source = "../../"

  name        = "master-01"
  target_node = var.proxmox_node
  cores       = 2
  memory      = 4096
  disk_size   = "40G"
  ip_address  = "192.168.2.10"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

module "master_02" {
  source = "../../"

  name        = "master-02"
  target_node = var.proxmox_node
  cores       = 2
  memory      = 4096
  disk_size   = "40G"
  ip_address  = "192.168.2.11"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

module "master_03" {
  source = "../../"

  name        = "master-03"
  target_node = var.proxmox_node
  cores       = 2
  memory      = 4096
  disk_size   = "40G"
  ip_address  = "192.168.2.12"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

# ============================================================================
# Worker Nodes
# ============================================================================

module "worker_01" {
  source = "../../"

  name        = "worker-01"
  target_node = var.proxmox_node
  cores       = 4
  memory      = 8192
  disk_size   = "80G"
  ip_address  = "192.168.2.20"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

module "worker_02" {
  source = "../../"

  name        = "worker-02"
  target_node = var.proxmox_node
  cores       = 4
  memory      = 8192
  disk_size   = "80G"
  ip_address  = "192.168.2.21"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

module "worker_03" {
  source = "../../"

  name        = "worker-03"
  target_node = var.proxmox_node
  cores       = 4
  memory      = 8192
  disk_size   = "80G"
  ip_address  = "192.168.2.22"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}
