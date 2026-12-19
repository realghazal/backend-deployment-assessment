# Verification record

Captured from the live deployment on 19 December 2026:

- `terraform validate`: Success; plan contained 27 resources and apply completed with `27 added, 0 changed, 0 destroyed`.
- VPC: `vpc-04151138a5976fa1d`, CIDR `10.0.0.0/16`.
- Bastion: `3.219.165.130`; backend private IP `10.0.10.86`; MongoDB private IP `10.0.11.71`.
- ALB: `startuptech-backend-alb-512557897.us-east-1.elb.amazonaws.com`.
- Backend-local health: HTTP 200, `{"cache":"disabled","database":"ok"}`.
- ALB health: HTTP 200, `{"cache":"disabled","database":"ok"}`.

These results are the live deployment evidence for the submitted infrastructure and application.
