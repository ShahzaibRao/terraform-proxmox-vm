# Multi-VM Example

This example demonstrates deploying multiple VMs with different configurations for a typical web application stack.

## What This Creates

- **web-01**: Web server (2 cores, 4GB RAM, 30GB disk)
- **db-01**: Database server (4 cores, 8GB RAM, 100GB disk)
- **app-01**: Application server (2 cores, 4GB RAM, 50GB disk)

## Usage

1. **Configure your variables**:
   ```bash
   cd examples/multi-vm
   # Edit terraform.tfvars with your Proxmox details
   ```

2. **Initialize and deploy**:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

3. **View outputs**:
   ```bash
   terraform output
   ```

## Module Pattern

This example shows how to create multiple VMs by invoking the module multiple times:

```hcl
module "web_server" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"
  name   = "web-01"
  # ... configuration
}

module "database_server" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"
  name   = "db-01"
  # ... configuration
}
```

## Clean Up

```bash
terraform destroy
```

