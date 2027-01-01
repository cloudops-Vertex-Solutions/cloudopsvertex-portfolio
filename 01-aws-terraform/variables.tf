variable "aws_region" {
  description = "AWS region for the demo infrastructure."
  type        = string
  default     = "eu-west-1"
}

variable "environment" {
  description = "Environment tag."
  type        = string
  default     = "demo"
}

variable "vpc_cidr" {
  description = "CIDR range for the VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR range for the public subnet."
  type        = string
  default     = "10.20.1.0/24"
}





variable "private_subnet_cidr" {
  description = "CIDR range for the private subnet."
  type        = string
  default     = "10.20.2.0/24"
}

variable "admin_cidr" {
  description = "Your public IP in CIDR notation, used only when an EC2 instance is enabled."
  type        = string
  default     = "127.0.0.1/32"
}

variable "create_instance" {
  description = "Whether to create a small EC2 demo instance. Disabled to avoid compute charges by default."
  type        = bool
  default     = false
}

variable "ami_id" {
  description = "A valid region-specific AMI ID. Required only when create_instance is true."
  type        = string
  default     = ""
}

variable "instance_type" {
  description = "EC2 instance type when create_instance is enabled."
  type        = string
  default     = "t3.micro"
}
