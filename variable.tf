variable "aws_access_key" {
  description = "AWS access key ID"
  type        = string
  sensitive   = true
}

variable "aws_secret_key" {
  description = "AWS secret access key"
  type        = string
  sensitive   = true
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "availability_zones" {
  description = "Availability zones used by the public and private subnets"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "local_ssh_cidr" {
  description = "Public IPv4 CIDR allowed to access EC2 over SSH"
  type        = string
  default     = "71.210.11.62/32"

  validation {
    condition     = can(cidrhost(var.local_ssh_cidr, 0))
    error_message = "local_ssh_cidr must be a valid IPv4 CIDR, for example 203.0.113.10/32."
  }
}

variable "key_pair_name" {
  description = "Name for the Terraform-managed EC2 key pair"
  type        = string
  default     = "main-web-key"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}