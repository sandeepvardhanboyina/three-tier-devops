
# Allocate an Elastic IP
resource "aws_eip" "app" {
  domain = "vpc"

  tags = {
    Name = "${var.project_name}-${var.environment}-app-eip"
  }
}

# Associate the Elastic IP with Application EC2
resource "aws_eip_association" "app" {
  instance_id   = var.app_instance_id
  allocation_id = aws_eip.app.id
}
