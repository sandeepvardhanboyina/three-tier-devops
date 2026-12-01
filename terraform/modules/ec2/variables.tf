
variable "project_name" {
  description = "Project name used for naming EC2 instances"
  type        = string
}

variable "environment" {
  description = "Deployment environment such as dev or prod"
  type        = string
}

variable "ami_id" {
  description = "AMI ID used to launch both EC2 instances"
  type        = string
}

variable "app_instance_type" {
  description = "EC2 instance type for the application server"
  type        = string
}

variable "jenkins_instance_type" {
  description = "EC2 instance type for the Jenkins server"
  type        = string
}

variable "public_subnet_id" {
  description = "Public subnet ID where EC2 instances will be launched"
  type        = string
}

variable "app_security_group_id" {
  description = "Security group ID for the application EC2 instance"
  type        = string
}

variable "jenkins_security_group_id" {
  description = "Security group ID for the Jenkins EC2 instance"
  type        = string
}

variable "key_name" {
  description = "AWS EC2 key pair name used for SSH access"
  type        = string
}

variable "app_user_data" {
  description = "Startup script for the application EC2 instance"
  type        = string
}

variable "jenkins_user_data" {
  description = "Startup script for the Jenkins EC2 instance"
  type        = string
}
