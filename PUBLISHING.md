# Publishing to Terraform Registry

This guide shows you how to publish your Terraform Proxmox VM module to the Terraform Registry and GitHub.

## Prerequisites

- [x] Module restructured (root directory contains the module)
- [x] Examples created and tested
- [x] README.md comprehensive and complete
- [ ] Git repository initialized
- [ ] GitHub repository created

## Step 1: Prepare Repository

### Repository Naming Convention

**CRITICAL**: Your repository MUST be named: `terraform-proxmox-vm`

Format: `terraform-<PROVIDER>-<NAME>`
- `<PROVIDER>` = `proxmox`
- `<NAME>` = `vm` (or your chosen name)

### Initialize Git (if not already done)

```bash
cd c:\Users\Shahzaib\Downloads\homeops-main\homeops-main\terraform

# Initialize Git
git init

# Add all files
git add .

# Verify what will be committed (check for sensitive files)
git status

# Create initial commit
git commit -m "Initial release: Terraform Proxmox VM module

- Cloud-init support for automated VM setup
- Configurable CPU, memory, disk, and network
- Comprehensive examples (single VM, multi-VM, K8s cluster)
- Well-documented with usage examples"
```

## Step 2: Create GitHub Repository

### Option A: GitHub CLI (Recommended)

```bash
# Install GitHub CLI: https://cli.github.com/

# Login
gh auth login

# Create repository
gh repo create terraform-proxmox-vm \
  --public \
  --source=. \
  --remote=origin \
  --description="Terraform module for deploying VMs on Proxmox with cloud-init support"

# Push to GitHub
git push -u origin main
```

### Option B: GitHub Website

1. Go to: https://github.com/new
2. **Repository name**: `terraform-proxmox-vm` (MUST match this format)
3. **Description**: "Terraform module for deploying VMs on Proxmox with cloud-init support"
4. **Visibility**: ✅ Public
5. **DO NOT** initialize with README, .gitignore, or license
6. Click "Create repository"

Then push your code:

```bash
git remote add origin https://github.com/YOUR_USERNAME/terraform-proxmox-vm.git
git branch -M main
git push -u origin main
```

## Step 3: Configure Repository

### Add Topics

On GitHub, click "⚙️" next to "About" and add topics:
- `terraform`
- `terraform-module`
- `proxmox`
- `infrastructure-as-code`
- `iac`
- `virtualization`
- `cloud-init`
- `homelab`

### Enable Features

In repository settings:
- ✅ Issues
- ✅ Discussions (optional, for Q&A)
- ✅ Projects (optional)

## Step 4: Create a Release

Terraform Registry requires at least one semantic version tag.

```bash
# Create and push a tag
git tag -a v1.0.0 -m "Initial release

Features:
- VM deployment with cloud-init
- Configurable resources (CPU, memory, disk)
- Network configuration with static IP
- SSH key authentication
- Comprehensive examples"

git push origin v1.0.0
```

### Create GitHub Release

1. Go to your repository on GitHub
2. Click "Releases" → "Create a new release"
3. Choose tag: `v1.0.0`
4. Release title: `v1.0.0 - Initial Release`
5. Description:
   ```markdown
   ## Features
   - ✨ VM deployment with cloud-init support
   - ⚙️ Configurable CPU, memory, disk, and network
   - 🔒 SSH key authentication
   - 📚 Comprehensive examples (single VM, multi-VM, Kubernetes cluster)
   
   ## Requirements
   - Terraform >= 1.6.0
   - Proxmox VE with API access
   - Cloud-init template
   
   ## Usage
   See [README.md](README.md) for usage examples.
   ```
6. Click "Publish release"

## Step 5: Publish to Terraform Registry

### Register Module

1. Go to: https://registry.terraform.io/
2. Click "Sign In" → Sign in with GitHub
3. Click "Publish" → "Module"
4. Select your repository: `terraform-proxmox-vm`
5. Click "Publish Module"

The registry will:
- Validate your module structure
- Generate documentation from README.md
- Make it available at: `registry.terraform.io/YOUR_USERNAME/proxmox-vm/proxmox`

### Verify Publication

After publishing, users can use your module:

```hcl
module "my_vm" {
  source  = "YOUR_USERNAME/proxmox-vm/proxmox"
  version = "1.0.0"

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

## Step 6: Promote Your Module

### Share on Social Media

**Reddit**:
- r/Terraform
- r/homelab
- r/Proxmox
- r/selfhosted

**Example Post**:
```
🚀 Just published a Terraform module for Proxmox VM deployment!

Features:
✨ Cloud-init support
⚙️ Configurable resources
🔒 SSH key authentication
📚 Complete examples (single VM, multi-VM, K8s cluster)

Perfect for homelabs and production!

Terraform Registry: registry.terraform.io/YOUR_USERNAME/proxmox-vm/proxmox
GitHub: github.com/YOUR_USERNAME/terraform-proxmox-vm

#Terraform #Proxmox #IaC #Homelab
```

**Twitter/X**:
```
🚀 New Terraform module: Proxmox VM deployment with cloud-init!

✨ Simple API
📦 Reusable
📚 Well-documented

registry.terraform.io/YOUR_USERNAME/proxmox-vm/proxmox

#Terraform #Proxmox #IaC
```

## Step 7: Maintain Your Module

### Semantic Versioning

Follow [semver.org](https://semver.org/):
- `v1.0.0` → `v1.0.1`: Bug fixes
- `v1.0.0` → `v1.1.0`: New features (backwards compatible)
- `v1.0.0` → `v2.0.0`: Breaking changes

### Release Process

```bash
# Make your changes
git add .
git commit -m "Add feature X"
git push

# Create new version
git tag -a v1.1.0 -m "Release v1.1.0

- Added feature X
- Fixed bug Y"

git push origin v1.1.0
```

### Update Registry

The Terraform Registry automatically detects new tags and updates your module!

## Troubleshooting

### Registry validation fails

**Check**:
- Repository name follows `terraform-<PROVIDER>-<NAME>` format
- At least one semantic version tag exists (e.g., `v1.0.0`)
- `versions.tf` exists with provider requirements
- `README.md` exists and is comprehensive

### Module not showing up

**Wait**: It can take a few minutes for the registry to index your module

**Verify**:
- Tag is pushed: `git tag -l`
- Repository is public
- You're signed in to the registry

## Security Checklist

Before publishing:

- [ ] No passwords or API tokens in code
- [ ] No IP addresses (except in examples with placeholders)
- [ ] No SSH keys committed
- [ ] `.gitignore` properly configured
- [ ] `terraform.tfvars` is ignored
- [ ] State files are ignored
- [ ] Example files use placeholder values

## Next Steps

After publishing:

1. ⭐ Star your own repository
2. 📝 Add badges to README
3. 📢 Share on social media
4. 👀 Monitor issues and PRs
5. 📊 Track usage statistics on Terraform Registry

---

**Congratulations!** 🎉 Your module is now publicly available on the Terraform Registry!
