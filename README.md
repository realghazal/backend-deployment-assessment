# StartupTech MuchToDo Backend Deployment Assessment

This repository implements the Month 1 Assessment for Gasali Abdulraheem (ALT/SOE/BAR/026/0036). It provisions the required AWS network, Bastion, private backend EC2 instance, private MongoDB EC2 instance, and public Application Load Balancer with Terraform. The backend is containerized with a multi-stage, non-root Docker image and runs with MongoDB through Docker Compose.

## Prerequisites

- AWS CLI configured for `us-east-1`
- Terraform 1.6+
- Docker Desktop with Compose v2
- An EC2 key pair in `us-east-1`
- Your current public IP in CIDR notation (`curl -4 https://ifconfig.me` then append `/32`)

## Local Docker run

```bash
cp Server/MuchToDo/.env.example .env
# Set a strong JWT_SECRET_KEY and MongoDB password in .env
docker compose up -d --build
docker compose ps
curl -i http://localhost:8080/health
docker compose down
```

## AWS provisioning

```bash
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
# Set my_ip_cidr and key_name in terraform/terraform.tfvars
terraform -chdir=terraform init
terraform -chdir=terraform plan -out=tfplan
terraform -chdir=terraform apply tfplan
terraform -chdir=terraform output
```

The Bastion is the only public SSH entry point. The backend and MongoDB instances are private. The ALB forwards port 80 to the backend on port 8080 and checks `/health`.

## Deployment to the backend through Bastion

Copy the application and compose files to the backend through an SSH ProxyJump. Set `.env` on the backend with a strong secret, then run:

```bash
docker compose up -d --build
docker compose ps
curl -i http://localhost:8080/health
```

Verify externally with `curl -i http://$(terraform -chdir=terraform output -raw alb_dns_name)/health`.

## Evidence and state

Place the 14 named screenshots from the assessment in `evidence/`. Review `terraform show` before submission and remove any sensitive values from exported state; never commit `terraform.tfvars`, `.env`, private keys, or credentials. Destroy billable resources after grading:

```bash
terraform -chdir=terraform destroy
```
