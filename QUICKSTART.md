# Quick Start Guide

Get your VMs up and running on Proxmox in minutes!

## Prerequisites

Before you begin, ensure you have:

### 1. Proxmox Server Setup
- [ ] Proxmox VE installed and accessible
- [ ] API access enabled (default port: 8006)
- [ ] Network connectivity to Proxmox server
- [ ] Admin credentials (username and password)

### 2. Cloud-Init Template
- [ ] Ubuntu Cloud-Init template created in Proxmox
- [ ] Template named `ubuntu-cloud` (or update the module variable)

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

### 3. Local Machine Requirements
- [ ] [Terraform](https://www.terraform.io/downloads) installed (v1.6.0 or later)
- [ ] SSH key pair generated (recommended)
- [ ] Network access to Proxmox server

## Step-by-Step Setup

### Step 1: Clone or Download This Repository

```bash
git clone <repository-url>
cd terraform
```

### Step 2: Configure Your Variables

Create your configuration file from the example:

```bash
# On Linux/Mac
cp terraform.tfvars.example terraform.tfvars

# On Windows (PowerShell)
Copy-Item terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your settings:

```hcl
# Update these with your Proxmox details
proxmox_api_url  = "https://YOUR_PROXMOX_IP:8006/api2/json"
proxmox_user     = "root@pam"
proxmox_password = "your-password"

# SSH configuration
ssh_user     = "admin"
ssh_password = "your-ssh-password"
ssh_keys     = "ssh-rsa AAAAB3NzaC1yc2E... your-key"

# Define your VMs
vms = {
  "my-first-vm" = {
    node       = "pve"              # Your Proxmox node name
    cores      = 2
    memory     = 2048
    disk_size  = "20G"
    ip_address = "192.168.2.10"     # Update to match your network
  }
}
```

> **💡 Tip**: Use environment variables for sensitive data:
> ```bash
> export TF_VAR_proxmox_password="your-password"
> export TF_VAR_ssh_password="your-ssh-password"
> ```

### Step 3: Initialize Terraform

```bash
terraform init
```

This downloads the required Proxmox provider and initializes your workspace.

### Step 4: Review the Plan

```bash
terraform plan
```

This shows you what Terraform will create. Review carefully!

### Step 5: Deploy Your VMs

```bash
terraform apply
```

Type `yes` when prompted to confirm.

### Step 6: Get Your VM Information

After deployment completes, Terraform will output:

```bash
# View outputs
terraform output

# Get specific output
terraform output vm_ips
```

You'll also find an `inventory.ini` file created automatically for Ansible!

## What's Next?

### Connect to Your VMs

```bash
# SSH into your VM
ssh admin@192.168.2.10

# Or use the SSH key
ssh -i ~/.ssh/id_rsa admin@192.168.2.10
```

### Use Ansible for Configuration

The generated `inventory.ini` file is ready for Ansible:

```bash
# Test connectivity
ansible all -i inventory.ini -m ping

# Run a playbook
ansible-playbook -i inventory.ini your-playbook.yml
```

### Modify Your Infrastructure

1. Edit `terraform.tfvars` to add/remove/modify VMs
2. Run `terraform plan` to preview changes
3. Run `terraform apply` to apply changes

### Destroy Resources

When you're done:

```bash
terraform destroy
```

## Common Use Cases

### Deploy a Single VM

```hcl
vms = {
  "web-server" = {
    node       = "pve"
    cores      = 2
    memory     = 4096
    disk_size  = "30G"
    ip_address = "192.168.2.10"
  }
}
```

### Deploy a Kubernetes Cluster

```hcl
vms = {
  "master-01" = {
    node       = "pve"
    cores      = 2
    memory     = 4096
    disk_size  = "40G"
    ip_address = "192.168.2.10"
  }
  "worker-01" = {
    node       = "pve"
    cores      = 4
    memory     = 8192
    disk_size  = "80G"
    ip_address = "192.168.2.20"
  }
  "worker-02" = {
    node       = "pve"
    cores      = 4
    memory     = 8192
    disk_size  = "80G"
    ip_address = "192.168.2.21"
  }
}
```

The `inventory.ini` will automatically group masters and workers!

## Troubleshooting

### Issue: "Error: error creating VM"

**Solution**: Check that:
- Your Proxmox credentials are correct
- The template `ubuntu-cloud` exists
- The target node name is correct
- Storage pool `local-lvm` exists (or update the module variable)

### Issue: "IP address conflict"

**Solution**: Ensure IP addresses:
- Are in your network range
- Don't conflict with DHCP assignments
- Aren't already in use

### Issue: "Can't connect to VM via SSH"

**Solution**: 
- Wait 1-2 minutes for cloud-init to complete
- Verify the VM is running in Proxmox
- Check network connectivity: `ping 192.168.2.10`
- Verify SSH keys are correctly formatted

### Issue: "Backend initialization failed"

**Solution**: 
- If you don't need remote state, remove or rename `backend.tf`
- For local state, no backend configuration is needed

## Getting Help

- Check the [README.md](README.md) for detailed documentation
- Review the [examples](examples/) directory
- Open an issue on GitHub
- Check Proxmox and Terraform documentation

## Security Best Practices

1. **Never commit sensitive files**:
   - `terraform.tfvars`
   - `terraform.tfstate`
   - `backend.tf` (if it contains credentials)

2. **Use environment variables** for passwords:
   ```bash
   export TF_VAR_proxmox_password="secret"
   export TF_VAR_ssh_password="secret"
   ```

3. **Use SSH keys** instead of passwords when possible

4. **Enable remote state encryption** for production use

5. **Restrict Proxmox API access** to specific IPs if possible

---

**Ready to deploy?** Follow the steps above and you'll have VMs running in minutes! 🚀
