# Kubernetes Cluster Example

This example demonstrates deploying a highly-available Kubernetes cluster with 3 control plane nodes and 3 worker nodes.

## What This Creates

### Control Plane (Masters)
- **master-01, master-02, master-03**: 2 cores, 4GB RAM, 40GB disk each

### Worker Nodes
- **worker-01, worker-02, worker-03**: 4 cores, 8GB RAM, 80GB disk each

**Total Resources**: 18 cores, 36GB RAM, 360GB disk

## Usage

1. **Configure your variables**:
   ```bash
   cd examples/kubernetes-cluster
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
   terraform output master_nodes
   terraform output worker_nodes
   ```

## Module Pattern

This example creates 6 VMs by invoking the module 6 times:

```hcl
module "master_01" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"
  name   = "master-01"
  # ... configuration
}

module "worker_01" {
  source = "github.com/YOUR_USERNAME/terraform-proxmox-vm"
  name   = "worker-01"
  # ... configuration
}
# ... and so on
```

## Next Steps: Install Kubernetes

After VMs are created, install Kubernetes using:

### Option 1: kubespray (Recommended)
```bash
git clone https://github.com/kubernetes-sigs/kubespray.git
cd kubespray

# Create inventory from Terraform outputs
terraform output -json > inventory.json

# Run kubespray
ansible-playbook -i inventory/mycluster/hosts.yaml cluster.yml
```

### Option 2: kubeadm
```bash
# SSH into master-01
ssh admin@192.168.2.10

# Initialize cluster
sudo kubeadm init --control-plane-endpoint=192.168.2.10:6443

# Join other masters and workers
```

### Option 3: k3s (Lightweight)
```bash
# Install on masters
curl -sfL https://get.k3s.io | sh -

# Join workers
curl -sfL https://get.k3s.io | K3S_URL=https://192.168.2.10:6443 K3S_TOKEN=<token> sh -
```

## Resource Requirements

Ensure your Proxmox node has:
- **CPU**: 18+ cores available
- **RAM**: 36GB+ available
- **Disk**: 360GB+ available storage

## Clean Up

```bash
terraform destroy
```

