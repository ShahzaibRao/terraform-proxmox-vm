# Terraform Proxmox VM Module

[![Terraform](https://img.shields.io/badge/Terraform-1.6+-623CE4?logo=terraform)](https://www.terraform.io/)
[![Proxmox](https://img.shields.io/badge/Proxmox-VE-E57000?logo=proxmox)](https://www.proxmox.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A Terraform module for deploying virtual machines on Proxmox with cloud-init support. Perfect for homelabs, development environments, and production infrastructure.

## ✨ Features

- 🚀 **Simple VM Deployment** - Create VMs with a single module call
- ☁️ **Cloud-Init Support** - Automatic VM initialization with SSH keys
- 🔒 **Secure by Default** - SSH key authentication and sensitive variable handling
- 📦 **Reusable Module** - Use in any Terraform configuration
- 🎯 **Flexible Configuration** - Customize CPU, memory, disk, network settings
- 📚 **Well Documented** - Comprehensive examples and guides

## 🚀 Quick Start

### Basic Usage

```hcl
module "my_vm" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"

  name        = "web-server"
  target_node = "pve"
  cores       = 2
  memory      = 4096
  disk_size   = "30G"
  ip_address  = "192.168.2.10"

  ssh_user     = "admin"
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}
```

### Multiple VMs

```hcl
module "web_server" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"

  name        = "web-01"
  target_node = "pve"
  cores       = 2
  memory      = 4096
  disk_size   = "30G"
  ip_address  = "192.168.2.10"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}

module "database_server" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"

  name        = "db-01"
  target_node = "pve"
  cores       = 4
  memory      = 8192
  disk_size   = "100G"
  ip_address  = "192.168.2.11"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}
```

## 📋 Requirements

| Name | Version |
|------|---------|
| [Terraform](https://www.terraform.io/downloads) | >= 1.6.0 |
| [Proxmox Provider](https://registry.terraform.io/providers/Telmate/proxmox/latest) | ~> 3.0 |

### Prerequisites

- Proxmox VE server (accessible via API)
- Cloud-init template in Proxmox (default name: `ubuntu-cloud`)
- SSH key pair (recommended)

<details>
<summary>📖 How to create a Cloud-Init template</summary>

```bash
# SSH into your Proxmox server and run:

# Download Ubuntu cloud image
wget https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-amd64.img

# Create a VM
qm create 9000 --name ubuntu-cloud --memory 2048 --net0 virtio,bridge=vmbr0

# Import the disk
qm importdisk 9000 jammy-server-cloudimg-amd64.img local-lvm

# Attach the disk
qm set 9000 --scsihw virtio-scsi-pci --scsi0 local-lvm:vm-9000-disk-0

# Add Cloud-Init drive
qm set 9000 --ide2 local-lvm:cloudinit

# Set boot order
qm set 9000 --boot c --bootdisk scsi0

# Add serial console
qm set 9000 --serial0 socket --vga serial0

# Convert to template
qm template 9000
```
</details>

## 📚 Module Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `name` | Name of the VM | `string` | - | yes |
| `target_node` | Proxmox node to deploy on | `string` | - | yes |
| `cores` | Number of CPU cores | `number` | - | yes |
| `memory` | RAM in MB | `number` | - | yes |
| `disk_size` | Disk size (e.g., "20G") | `string` | - | yes |
| `ip_address` | Static IP address | `string` | - | yes |
| `ssh_user` | SSH username | `string` | - | yes |
| `ssh_password` | SSH password | `string` | - | yes |
| `ssh_keys` | SSH public keys | `string` | - | yes |
| `template` | Cloud-init template name | `string` | `"ubuntu-cloud"` | no |
| `storage` | Storage pool | `string` | `"local-lvm"` | no |
| `gateway` | Network gateway | `string` | `"192.168.2.1"` | no |
| `bridge` | Network bridge | `string` | `"vmbr0"` | no |

## 📤 Module Outputs

| Name | Description |
|------|-------------|
| `vm_id` | The ID of the created VM |
| `ip_address` | The IP configuration of the VM |
| `vm_name` | The name of the VM |

## 📖 Examples

### Single VM
See [examples/single-vm](examples/single-vm/) for a complete example.

### Multiple VMs
See [examples/multi-vm](examples/multi-vm/) for deploying a multi-tier application.

### Kubernetes Cluster
See [examples/kubernetes-cluster](examples/kubernetes-cluster/) for deploying a 6-node Kubernetes cluster.

## 🔧 Provider Configuration

You need to configure the Proxmox provider in your root module:

```hcl
terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "~> 3.0"
    }
  }
}

provider "proxmox" {
  pm_api_url      = "https://192.168.1.100:8006/api2/json"
  pm_tls_insecure = true
  pm_user         = "root@pam"
  pm_password     = var.proxmox_password  # Use variables for sensitive data
}
```

## 🔒 Security Best Practices

1. **Use environment variables for secrets**:
   ```bash
   export TF_VAR_proxmox_password="your-password"
   export TF_VAR_ssh_password="your-password"
   ```

2. **Use SSH keys instead of passwords** when possible

3. **Store state remotely** with encryption for team collaboration

4. **Never commit** `terraform.tfvars` or state files to version control

## 📁 Module Structure

```
terraform-proxmox-vm/
├── main.tf              # Module implementation
├── variables.tf         # Module inputs
├── outputs.tf           # Module outputs
├── versions.tf          # Provider requirements
├── README.md            # This file
├── LICENSE              # MIT License
└── examples/            # Usage examples
    ├── single-vm/
    ├── multi-vm/
    └── kubernetes-cluster/
```

## 🚀 Publishing to Terraform Registry

### Repository Setup

1. **Repository name must be**: `terraform-proxmox-vm`
   - Format: `terraform-<PROVIDER>-<NAME>`

2. **Create a release**:
   ```bash
   git tag -a v1.0.0 -m "Initial release"
   git push origin v1.0.0
   ```

3. **Publish to registry**:
   - Go to https://registry.terraform.io/
   - Sign in with GitHub
   - Click "Publish" → "Module"
   - Select your repository

### Using from Terraform Registry

Once published, users can reference your module:

```hcl
module "my_vm" {
  source  = "YOUR_USERNAME/proxmox-vm/proxmox"
  version = "1.0.0"

  name        = "web-server"
  target_node = "pve"
  # ... other variables
}
```

## 🔍 Troubleshooting

<details>
<summary><strong>VM creation fails</strong></summary>

**Check**:
- Proxmox credentials are correct
- Template `ubuntu-cloud` exists
- Target node name is correct
- Storage pool exists
- Sufficient resources available
</details>

<details>
<summary><strong>Can't SSH into VM</strong></summary>

**Solutions**:
1. Wait 1-2 minutes for cloud-init to complete
2. Verify VM is running in Proxmox
3. Check network connectivity: `ping <vm-ip>`
4. Verify SSH key format
</details>

<details>
<summary><strong>IP address conflict</strong></summary>

**Ensure**:
- IPs are outside DHCP range
- No other devices use these IPs
- Network configuration matches your setup
</details>

## 🤝 Contributing

Contributions are welcome! Please:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📝 License

This module is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Telmate Proxmox Provider](https://github.com/Telmate/terraform-provider-proxmox)
- [Proxmox VE](https://www.proxmox.com/)
- [HashiCorp Terraform](https://www.terraform.io/)

## 📞 Support

- 📖 Check the [examples](examples/) directory
- 🐛 [Open an issue](https://github.com/YOUR_USERNAME/terraform-proxmox-vm/issues)
- 💡 [Request a feature](https://github.com/YOUR_USERNAME/terraform-proxmox-vm/issues/new)

---

**Made with ❤️ for the Terraform community**