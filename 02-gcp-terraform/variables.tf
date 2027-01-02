variable "project_id" {
  description = "Existing Google Cloud project ID"
  type        = string
}

variable "region" {
  description = "Google Cloud region"
  type        = string
  default     = "asia-south1"
}

variable "zone" {
  description = "Compute Engine zone in the selected region"
  type        = string
  default     = "asia-south1-a"
}

variable "environment" {
  description = "Environment name used in resource names"
  type        = string
  default     = "dev"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,10}$", var.environment))
    error_message = "Use 2-11 lowercase letters, numbers or hyphens, starting with a letter."
  }
}

variable "network_name" {
  description = "Custom VPC network name"
  type        = string
  default     = "cov-dev-vpc"
}

variable "subnet_name" {
  description = "Private subnet name"
  type        = string
  default     = "cov-dev-private-subnet"
}

variable "subnet_cidr" {
  description = "Primary IPv4 range for the private subnet"
  type        = string
  default     = "10.20.1.0/24"
}

variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
  default     = "e2-micro"
}

variable "boot_disk_size_gb" {
  description = "VM boot disk size in GB"
  type        = number
  default     = 20

  validation {
    condition     = var.boot_disk_size_gb >= 10 && var.boot_disk_size_gb <= 100
    error_message = "Boot disk size must be between 10 and 100 GB."
  }
}

variable "labels" {
  description = "Labels applied to supported resources"
  type        = map(string)
  default = {
    managed_by = "terraform"
    owner      = "cloudopsvertex"
    purpose    = "portfolio-demo"
  }
}
