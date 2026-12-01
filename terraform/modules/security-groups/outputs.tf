
output "app_security_group_id" {
  description = "Security group ID for the Application EC2 instance"
  value       = aws_security_group.app.id
}

output "jenkins_security_group_id" {
  description = "Security group ID for the Jenkins EC2 instance"
  value       = aws_security_group.jenkins.id
}
