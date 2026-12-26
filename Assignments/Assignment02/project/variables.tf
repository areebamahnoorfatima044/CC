variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the subnet"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr_block))
    error_message = "Enter a valid IPv4 VPC CIDR."
  }
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet"
  type        = string

  validation {
    condition = try(
      can(cidrnetmask(var.subnet_cidr_block)) &&
      tonumber(split("/", var.subnet_cidr_block)[1]) >= tonumber(split("/", var.vpc_cidr_block)[1]) &&
      cidrhost("${cidrhost(var.subnet_cidr_block, 0)}/${split("/", var.vpc_cidr_block)[1]}", 0) == cidrhost(var.vpc_cidr_block, 0),
      false
    )
    error_message = "Enter a valid IPv4 subnet CIDR contained within the VPC."
  }
}

variable "env_prefix" {
  description = "Unique environment naming prefix"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key"
  type        = string
}

variable "backend_servers" {
  description = "List of three Apache backend servers"

  type = list(object({
    name        = string
    suffix      = string
    script_path = string
  }))

  validation {
    condition = (
      length(var.backend_servers) == 3 &&
      toset([for s in var.backend_servers : s.name]) ==
      toset(["web-1", "web-2", "web-3"])
    )
    error_message = "Backend names must be web-1, web-2 and web-3."
  }
}
