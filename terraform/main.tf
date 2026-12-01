
# ---------------------------------------
# 1. VPC Module
# ---------------------------------------

module "vpc" {
  source = "./modules/vpc"

  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
}


# ---------------------------------------
# 2. Security Groups Module
# ---------------------------------------

module "security_groups" {
  source = "./modules/security-groups"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  my_ip        = var.my_ip
}


# ---------------------------------------
# 3. AWS SSH Key Pair
# ---------------------------------------

resource "aws_key_pair" "devops" {
  key_name   = "${var.project_name}-${var.environment}-key"
  public_key = file(pathexpand(var.public_key_path))

  tags = {
    Name = "${var.project_name}-${var.environment}-key"
  }
}


# ---------------------------------------
# 4. Ubuntu AMI Lookup
# ---------------------------------------

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


# ---------------------------------------
# 5. EC2 Module
# ---------------------------------------

module "ec2" {
  source = "./modules/ec2"

  project_name              = var.project_name
  environment               = var.environment
  ami_id                    = data.aws_ami.ubuntu.id
  app_instance_type         = var.app_instance_type
  jenkins_instance_type     = var.jenkins_instance_type
  public_subnet_id          = module.vpc.public_subnet_id
  app_security_group_id     = module.security_groups.app_security_group_id
  jenkins_security_group_id = module.security_groups.jenkins_security_group_id
  key_name                  = aws_key_pair.devops.key_name

  app_user_data     = file("${path.module}/user_data/app.sh")
  jenkins_user_data = file("${path.module}/user_data/jenkins.sh")
}


# ---------------------------------------
# 6. Elastic IP Module
# ---------------------------------------

module "elastic_ip" {
  source = "./modules/elastic-ip"

  project_name    = var.project_name
  environment     = var.environment
  app_instance_id = module.ec2.app_instance_id
}
