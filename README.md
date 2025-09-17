# Strapi + Terraform + Docker (AWS Free Tier)

This is a minimal example project that deploys Strapi (headless CMS) on an AWS EC2 instance using Terraform.
The EC2 instance runs Docker and docker-compose to launch the official Strapi image.

## Files
- `main.tf` - Terraform resources (EC2, security group, key pair)
- `variables.tf` - Terraform variables
- `outputs.tf` - Terraform outputs
- `install-strapi.sh` - User data script that installs Docker and runs docker-compose
- `docker-compose.yml` - Local docker-compose used by the user-data script
- `.gitignore` - Helpful ignores

## Quick start (local machine)
1. Install Terraform and AWS CLI and configure `aws configure`.
2. Ensure you have an SSH public key (e.g. `~/.ssh/id_rsa.pub`).
3. Optionally update `variables.tf` values.
4. Init, plan, apply:
```bash
terraform init
terraform plan
terraform apply -auto-approve
```
5. Get the public IP:
```bash
terraform output strapi_public_ip
```
6. Open `http://<IP>:1337/admin` in your browser.

## Notes & Safety
- The AMI ID in `variables.tf` is for Amazon Linux 2 in us-east-1 and may change. If Terraform fails to find the AMI, replace it with a current Amazon Linux 2 AMI for your region.
- Leaving port 1337 open to the world is convenient for testing but not recommended for production.
