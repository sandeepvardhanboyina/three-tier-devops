
# Application URL using Elastic IP
output "app_url" {
  description = "URL to access the three-tier application"
  value       = "http://${module.elastic_ip.elastic_ip}"
}

# Application Elastic IP
output "app_public_ip" {
  description = "Static public IP of the Application EC2"
  value       = module.elastic_ip.elastic_ip
}

# Application EC2 Instance ID
output "app_instance_id" {
  description = "Application EC2 instance ID"
  value       = module.ec2.app_instance_id
}

# Application EC2 Private IP
output "app_private_ip" {
  description = "Private IP of Application EC2"
  value       = module.ec2.app_private_ip
}

# Jenkins Dashboard URL
output "jenkins_url" {
  description = "URL to access Jenkins dashboard"
  value       = "http://${module.ec2.jenkins_public_ip}:8080"
}

# Jenkins EC2 Public IP
output "jenkins_public_ip" {
  description = "Public IP of Jenkins EC2"
  value       = module.ec2.jenkins_public_ip
}

# Jenkins EC2 Instance ID
output "jenkins_instance_id" {
  description = "Jenkins EC2 instance ID"
  value       = module.ec2.jenkins_instance_id
}

# SSH command for Application EC2
output "app_ssh_command" {
  description = "SSH command to connect to Application EC2"
  value       = "ssh -i <PRIVATE_KEY_PATH> ubuntu@${module.elastic_ip.elastic_ip}"
}

# SSH command for Jenkins EC2
output "jenkins_ssh_command" {
  description = "SSH command to connect to Jenkins EC2"
  value       = "ssh -i <PRIVATE_KEY_PATH> ubuntu@${module.ec2.jenkins_public_ip}"
}
    