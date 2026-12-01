
variable "project_name" {
  description = "Project name used for naming AWS resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment such as dev or prod"
  type        = string
}

variable "app_instance_id" {
  description = "EC2 instance ID to associate with the Elastic IP"
  type        = string
}
    