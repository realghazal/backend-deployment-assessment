# StartupTech MuchToDo Backend Deployment

I completed the Month 1 Cloud Engineering assessment for Gasali Abdulraheem (ALT/SOE/BAR/026/0036). I used the supplied MuchToDo backend, provisioned its AWS hosting environment with Terraform, containerized the Go API, and connected it to MongoDB with Docker Compose.

## What I built

I created a `10.0.0.0/16` VPC with DNS support, two public subnets, two private subnets, an Internet Gateway, a NAT Gateway, and associated route tables. I placed the Bastion host in a public subnet and kept the backend and MongoDB instances private.

I restricted network access through separate security groups. The ALB accepts HTTP/HTTPS from the internet, the backend accepts port `8080` only from the ALB and SSH only from the Bastion, and MongoDB accepts port `27017` only from the backend security group.

I provisioned three Amazon Linux 2 `t3.micro` instances: a Bastion host, the MuchToDo backend host, and a MongoDB host. I also created an Application Load Balancer with a target group on port `8080` and a `/health` health check.

## Application and containerization

I kept the backend source under `Server/MuchToDo`. My [`Dockerfile`](Dockerfile) uses a Go build stage and a small Alpine runtime stage. The final process runs as the non-root `app` user, exposes port `8080`, and includes a container health check for `/health`.

My [`docker-compose.yml`](docker-compose.yml) defines the backend and MongoDB services, persistent MongoDB storage, a shared network, a MongoDB health dependency, restart policies, and the environment required by the API.

## Live deployment result

Terraform completed successfully with 27 resources created. The deployed resources are:

| Resource | Value |
|---|---|
| VPC | `vpc-04151138a5976fa1d` (`10.0.0.0/16`) |
| Bastion public IP | `3.219.165.130` |
| Backend private IP | `10.0.10.86` |
| MongoDB private IP | `10.0.11.71` |
| ALB | `startuptech-backend-alb-512557897.us-east-1.elb.amazonaws.com` |

The backend and MongoDB containers are running on the private backend host. The local backend check and the public ALB check both returned HTTP 200:

```json
{"cache":"disabled","database":"ok"}
```

I recorded the live Terraform and endpoint verification in [`evidence/verification.md`](evidence/verification.md).

## Repository layout

The repository contains the Go service, Docker configuration, Terraform resources and outputs, EC2 user-data scripts, the sanitized Terraform state export, and the evidence record used for the assessment.

The infrastructure remains available in AWS for review. I can destroy the billable resources after grading with `terraform -chdir=terraform destroy`.
