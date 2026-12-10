# Project 17: Multi-Tier AWS Infrastructure with Terraform & LocalStack

This project automates a multi-tier AWS network, compute, load-balancing, DNS, and database architecture using **Terraform**, tested locally against **LocalStack** on Windows.

## Architecture Overview

- **Networking & Routing (`vpc.tf`, `subnets.tf`):** Provisions a custom VPC, availability zones, public and private subnets, an Internet Gateway (IGW), public/private route tables, route table associations, and a NAT Gateway (when enabled). Public subnets route `0.0.0.0/0` to the Internet Gateway; private subnets route outbound traffic through the NAT Gateway (or stay isolated without a default internet route).
- **Security Groups (`security.tf`):** Enforces least-privilege access across tiers (`ext-alb-sg`, `int-alb-sg`, app tier security group, and `datalayer-sg` / `rds-sg`) with aligned protocols and ports (`HTTP:80` across load balancer listeners, target groups, health checks, and backend targets in non-TLS/lab mode, or `HTTPS:443` end-to-end when TLS is configured).
- **Compute & Load Balancing (`alb.tf`, compute/ASG config):** Configures Application Load Balancers, target groups, listeners, and health checks alongside EC2 / Launch Template / Auto Scaling Group compute resources and bootstrap steps (conditionally gated so disabled ALBs never cause invalid Route 53 references).
- **DNS & Certificates (`cert.tf`):** Configures Route 53 alias records (only when the external load balancer and domain variables are enabled) and ACM certificate resources.
- **Storage & Database (`efs.tf`, `rds.tf`):** Defines EFS/KMS resources and an RDS database instance with encryption enabled (`storage_encrypted = true`), backup retention, and credentials supplied via environment variables (`TF_VAR_*`) rather than hardcoded values.

## `enable_pro_services` Toggle Behavior

- `enable_pro_services` defaults to `false` in both `variables.tf` and this documentation so core networking and non-Pro resources can be formatted, validated, and planned without requiring paid Pro/Ultimate features.
- Setting `enable_pro_services = true` enables Pro/Ultimate-gated resources (such as NAT Gateway, Route 53 records, EFS, or RDS) where supported by your license and LocalStack tier.
- Conditional resources (such as external ALB and Route 53 alias records) check their enable flags cleanly so both `enable_pro_services = false` and `enable_pro_services = true` plan without invalid resource references.

## LocalStack vs. Real AWS Differences

- **LocalStack Emulation vs. Limitations:** LocalStack emulates core AWS APIs locally at `http://localhost:4566`, while certain advanced or Pro/Ultimate services (such as full `elbv2` target health/routing, `efs`, `rds` failover/snapshots, or NAT/IGW data-plane packet forwarding) may be stubbed, limited, or require a paid license. Clearly distinguish resources that were only planned/simulated from those verified running.
- **Production AWS Adjustments:** In a real AWS environment, use production safeguards such as `multi_az = true`, `deletion_protection = true`, `skip_final_snapshot = false` (with a `final_snapshot_identifier`), `storage_encrypted = true`, HTTPS/TLS termination on listeners, and secret management via AWS Secrets Manager or `TF_VAR_*` (never committed `.tfvars` or tokens).

## Local Workflow (PowerShell)

1. Start LocalStack (if testing live local endpoints) and verify `http://localhost:4566` is reachable.
2. Format, initialize, and validate the configuration:
   ```powershell
   terraform fmt -recursive
   terraform init -backend=false
   terraform validate