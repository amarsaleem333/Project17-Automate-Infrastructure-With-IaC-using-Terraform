variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "steghub-lab"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "enable_pro_services" {
  description = "Enable LocalStack Pro/Ultimate resources (NAT Gateway, RDS, Route 53)"
  type        = bool
  default     = false
}

variable "enable_external_alb" {
  description = "Enable external Application Load Balancer"
  type        = bool
  default     = true
}

variable "domain_name" {
  description = "Optional Route 53 domain name"
  type        = string
  default     = ""
}

variable "route53_zone_id" {
  description = "Optional Route 53 hosted zone ID"
  type        = string
  default     = ""
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Database admin username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Database password (supply via TF_VAR_db_password)"
  type        = string
  sensitive   = true
  default     = "ChangeMeInEnv123!"
}