variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS / LocalStack region"
}

variable "project_name" {
  type        = string
  default     = "project17"
  description = "Project prefix for resource names"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the main VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  description = "CIDR blocks for public subnets"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
  description = "CIDR blocks for private subnets"
}

variable "enable_pro_services" {
  type        = bool
  default     = false
  description = "Enable NAT Gateway, RDS, EFS, and conditional Route 53 records"
}

variable "enable_external_alb" {
  type        = bool
  default     = true
  description = "Enable external Application Load Balancer and HTTP listener"
}

variable "domain_name" {
  type        = string
  default     = ""
  description = "Optional domain name for Route 53 alias record"
}

variable "route53_zone_id" {
  type        = string
  default     = ""
  description = "Optional Route 53 hosted zone ID"
}

variable "db_name" {
  type        = string
  default     = "appdb"
  description = "Database name for RDS instance"
}

variable "db_username" {
  type        = string
  default     = "admin"
  sensitive   = true
  description = "Database master username"
}

variable "db_password" {
  type        = string
  default     = "ChangeMe12345!"
  sensitive   = true
  description = "Database master password"
}

variable "tags" {
  type        = map(string)
  default     = { Project = "Project17" }
  description = "Common tags applied to resources"
}