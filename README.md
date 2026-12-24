# Automate Infrastructure With IaC Using Terraform (Project 17)

Production-style, multi-tier AWS cloud infrastructure automated with **Terraform (Infrastructure as Code)** and validated locally using **LocalStack Pro**. This project provisions a highly available VPC network, conditional Application Load Balancers, Auto Scaling compute tiers, shared Amazon EFS storage, KMS-encrypted RDS MySQL, and ACM/Route 53 DNS configuration.

---

## Architecture Overview

The infrastructure spans multiple Availability Zones and separates public ingress from private compute and database layers:

- **Networking & Edge (`vpc`, `subnets`, `nat`):** Custom VPC with public and private subnets across Availability Zones, Internet Gateway, NAT Gateways, and isolated route tables.
- **Load Balancing & Ingress (`alb.tf`):** Internet-facing external Application Load Balancer (`enable_external_alb`) and internal Application Load Balancer routing traffic to backend target groups.
- **Compute & Auto Scaling (`asg`, `launch_template`):** Auto Scaling Groups with launch templates and security groups enforcing least-privilege ingress from the load balancer tier.
- **Shared Storage (`efs_resources.tf`):** Amazon EFS file system with multi-AZ mount targets secured via dedicated security group rules (`aws_security_group.rds.id`).
- **Database & Encryption (`rds`, `kms`):** Multi-AZ RDS MySQL instance deployed in private subnets with KMS encryption at rest.
- **DNS & TLS (`cert.tf`):** AWS Certificate Manager (ACM) TLS certificate validation and Route 53 alias records pointing to `aws_lb.app[0]`.
- **Conditional Pro Services (`enable_pro_services`):** Feature flags allowing seamless switching between lightweight local emulation and full enterprise AWS/LocalStack Pro resources.

---

## Repository Structure

```text
.
├── alb.tf                  # External and internal Application Load Balancers & target groups
├── cert.tf                 # ACM certificates and Route 53 DNS alias records
├── efs_resources.tf        # Amazon EFS file system and mount targets
├── variables.tf            # Input variable declarations (network, toggles, DB, tags)
├── .gitignore              # Excludes .terraform/, state files (*.tfstate*), and tfplan
└── README.md               # Project documentation and deployment guide
(Note: Additional modular .tf files in your root directory—such as provider, VPC/networking, ASG, RDS, and outputs—are automatically loaded together by Terraform during initialization and execution.)

Input Variables (variables.tf)
Variable

Description

region

Target AWS region for resource deployment

project_name

Prefix identifier applied to provisioned resources

vpc_cidr

CIDR block for the custom VPC

public_subnet_cidrs

List of CIDR blocks for public subnets across AZs

private_subnet_cidrs

List of CIDR blocks for private application and data subnets

enable_pro_services

Boolean toggle to enable LocalStack Pro / enterprise AWS services

enable_external_alb

Boolean toggle to provision the internet-facing Application Load Balancer

domain_name

Primary domain name for ACM TLS certificate and Route 53 records

route53_zone_id

Hosted Zone ID in Route 53 for DNS record management

db_name

Initial MySQL database name

db_username

Master username for the RDS database

db_password

Sensitive master password for the RDS database

tags

Common resource tags map applied across AWS resources


more_horiz
Prerequisites
Terraform CLI (v1.5+)

Docker Desktop & LocalStack Pro (running on http://localhost:4566 with ec2, elbv2, autoscaling, efs, rds, kms, route53, and acm enabled) — or an active AWS Account with IAM credentials configured.

Local Deployment & Validation (LocalStack Pro)
1.
Start LocalStack and verify service health:

Bash

arrow_circle_down

content_copy
docker start localstack
curl -s http://localhost:4566/_localstack/health
2.
Initialize Terraform providers and modules:

Bash

arrow_circle_down

content_copy
terraform init
3.
Validate syntax and resource references:

Bash

arrow_circle_down

content_copy
terraform validate
4.
Generate and review the execution plan:

Bash

arrow_circle_down

content_copy
terraform plan -out=tfplan
5.
Apply the infrastructure stack:

Bash

arrow_circle_down

content_copy
terraform apply -auto-approve
6.
Tear down resources when finished:

Bash

arrow_circle_down

content_copy
terraform destroy -auto-approve
Key Implementation Highlights
Clean Repository Hygiene: Configured .gitignore and scrubbed historical .terraform/ provider binaries, .tfstate snapshots, and tfplan artifacts to keep the repository lightweight and compliant with GitHub size limits.

Modular Feature Toggles: Used conditional expressions (count / boolean flags such as enable_external_alb and enable_pro_services) so the same codebase supports cost-effective local testing and full multi-tier AWS deployment.

Validated Resource Dependencies: Standardized security group references on EFS mount targets and dynamic indexing on ALB Route 53 alias targets (aws_lb.app[0]) for zero-error validation.
