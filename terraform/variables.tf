
# General Project Variables

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment such as dev or prod"
  type        = string
}

variable "owner" {
  description = "Owner of the AWS infrastructure"
  type        = string
}

variable "aws_region" {
  description = "AWS region for deploying infrastructure"
  type        = string
}


# VPC Variables

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the public subnet"
  type        = string
}


# Security Group Variables

variable "my_ip" {
  description = "Administrator public IP address in CIDR notation"
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip, 0)) && endswith(var.my_ip, "/32")
    error_message = "my_ip must be a valid single-host IPv4 CIDR ending in /32."
  }
}


# EC2 Variables

variable "app_instance_type" {
  description = "EC2 instance type for the application server"
  type        = string
}

variable "jenkins_instance_type" {
  description = "EC2 instance type for the Jenkins server"
  type        = string
}

variable "public_key_path" {
  description = "Path to the SSH public key used for the AWS key pair"
  type        = string
}
