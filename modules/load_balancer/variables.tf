variable "alb_name" {
  description = "The name of the ALB"
  default     = "my-alb"
}

variable "domain_name" {
  description = ""
  type        = string
}

variable "root_redirect" {
  description = "Whether to create an extra load balancer rule for root of domain. (e.g. vanderbilt.ai -> www.vanderbilt.ai)"
  type        = bool
  default     = false
}

variable "app_route53_zone_id" {
  description = "The Route53 hosted zone ID for the domain"
}

variable "target_group_name" {
  description = "The name of the target group for the production environment"
  default     = "gen-ai-tg"
}

variable "target_group_port" {
  description = "The port of the target group"
  type        = string  
  default     = 3000
}

variable "alb_security_group_name" {
  description = "The name of the security group for the ALB"
  default     = "gen-ai-alb-sg"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for the public subnets"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for the private subnets"
  type        = list(string)
}

variable "alb_logging_bucket_name" {
  description = "ALB Logging Bucket Name"
  type        = string
}

variable "region" {
  description = "The AWS region"
  type        = string
  default     = "us-east-1"
}

variable "ssl_policy" {
  description = "ELB security policy for the HTTPS listeners. Must be a TLS 1.3 post-quantum (PQ) policy. The default supports TLS 1.3 with hybrid PQ key exchange and remains compatible with TLS 1.2 clients. Use the FIPS variant (ELBSecurityPolicy-TLS13-1-2-Res-FIPS-PQ-2025-09) if FIPS is required, or ELBSecurityPolicy-TLS13-1-3-PQ-2025-09 for TLS 1.3 only."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"

  validation {
    condition     = can(regex("^ELBSecurityPolicy-TLS13-.*PQ", var.ssl_policy))
    error_message = "ssl_policy must be a TLS 1.3 post-quantum ELB policy (ELBSecurityPolicy-TLS13-*-PQ-*)."
  }
}

variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
  default     = "main-vpc"
}
