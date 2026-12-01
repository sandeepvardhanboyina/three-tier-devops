
# Elastic IP address
output "elastic_ip" {
  description = "Static public IP address assigned to Application EC2"
  value       = aws_eip.app.public_ip
}

# Elastic IP allocation ID
output "allocation_id" {
  description = "AWS allocation ID of the Elastic IP"
  value       = aws_eip.app.id
}
