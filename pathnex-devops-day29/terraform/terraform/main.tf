
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Default VPC
data "aws_vpc" "default" {
  default = true
}

# Default subnet
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Create security group
resource "aws_security_group" "pathnex_sg" {
  name        = "pathnex-security-group"
  description = "Security group for Pathnex DevOps project"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH - restricted to your IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Kubernetes NodePort"
    from_port   = 30080
    to_port     = 30080
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "Pathnex-SG"
    Institute   = "Pathnex"
    Team        = "DevOps"
    Environment = "prod"
    Project     = "Pathnex-Training"
  }
}

# Create AWS Key Pair
resource "aws_key_pair" "pathnex_key" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

# Create EC2 instance
resource "aws_instance" "pathnex_ec2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = data.aws_subnets.default.ids[0]
  vpc_security_group_ids = [aws_security_group.pathnex_sg.id]
  key_name               = aws_key_pair.pathnex_key.key_name

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name        = "Pathnex-DevOps-Server"
    Institute   = "Pathnex"
    Team        = "DevOps"
    Environment = "prod"
    Project     = "Pathnex-Training"
  }
}

# Create separate EBS volume
resource "aws_ebs_volume" "pathnex_ebs" {
  availability_zone = aws_instance.pathnex_ec2.availability_zone
  size              = var.volume_size
  type              = "gp3"

  tags = {
    Name    = "Pathnex-EBS"
    Project = "Pathnex-Training"
  }
}

# Attach EBS volume
resource "aws_volume_attachment" "pathnex_attachment" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.pathnex_ebs.id
  instance_id = aws_instance.pathnex_ec2.id

  # Avoid detaching the volume during routine destroy operations
  # if the volume is still mounted.
  force_detach = false
}
