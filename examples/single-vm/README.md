# Single VM Example

This example demonstrates deploying a single virtual machine using the Proxmox VM module.

## What This Creates

- 1 VM named `web-server`
- 2 CPU cores, 4GB RAM, 30GB disk
- Static IP address

## Usage

1. **Configure your variables**:
   ```bash
   cd examples/single-vm
   # Edit terraform.tfvars with your Proxmox details
   ```

2. **Initialize and deploy**:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

3. **Access your VM**:
   ```bash
   # Get the VM details
   terraform output
   
   # SSH into the VM
   ssh admin@192.168.2.10
   ```

## Module Reference

This example uses the module with local source (`../../`). In your own projects, reference the module from GitHub:

```hcl
module "web_server" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"

  name        = "web-server"
  target_node = "pve"
  cores       = 2
  memory      = 4096
  disk_size   = "30G"
  ip_address  = "192.168.2.10"

  ssh_user     = var.ssh_user
  ssh_password = var.ssh_password
  ssh_keys     = var.ssh_keys
}
```

## Clean Up

```bash
terraform destroy
```

