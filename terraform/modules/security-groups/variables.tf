
variable "project_name" {
  description = "Project name used for naming AWS resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment such as dev or prod"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC where security groups will be created"
  type        = string
}

variable "my_ip" {
  description = "Administrator public IP address in CIDR format for SSH and Jenkins access"
  type        = string
}
