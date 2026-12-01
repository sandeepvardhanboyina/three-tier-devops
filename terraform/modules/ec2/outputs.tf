
# Application EC2 Instance ID
output "app_instance_id" {
  description = "Instance ID of the application EC2 server"
  value       = aws_instance.app.id
}

# Application EC2 Public IP
output "app_public_ip" {
  description = "Public IP address of the application EC2 server"
  value       = aws_instance.app.public_ip
}

# Application EC2 Private IP
output "app_private_ip" {
  description = "Private IP address of the application EC2 server"
  value       = aws_instance.app.private_ip
}

# Jenkins EC2 Instance ID
output "jenkins_instance_id" {
  description = "Instance ID of the Jenkins EC2 server"
  value       = aws_instance.jenkins.id
}

# Jenkins EC2 Public IP
output "jenkins_public_ip" {
  description = "Public IP address of the Jenkins EC2 server"
  value       = aws_instance.jenkins.public_ip
}

# Jenkins EC2 Private IP
output "jenkins_private_ip" {
  description = "Private IP address of the Jenkins EC2 server"
  value       = aws_instance.jenkins.private_ip
}
