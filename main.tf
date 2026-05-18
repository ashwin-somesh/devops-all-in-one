terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Create a Security Group to open required ports
resource "aws_security_group" "devops_sg" {
  name        = "devops-project-sg"
  description = "Allow inbound traffic for DevOps tools"

  # SSH (Linux Access)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Jenkins (8080), Portainer (9443), Python App Service (32000), Grafana (3000)
  ingress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Provision the EC2 Server
resource "aws_instance" "devops_server" {
  ami                    = "ami-0c7217cdde317cfec" # Ubuntu 22.04 LTS in us-east-1
  instance_type          = "t3.medium"            # Minikube requires at least 2 vCPUs & 2GB RAM
  vpc_security_group_ids = [aws_security_group.devops_sg.id]
  key_name               = "your-aws-ssh-key"     # Replace with your pre-created AWS key pair name

  tags = {
    Name = "DevOps-Engine-Room"
  }
}

output "server_public_ip" {
  value = aws_instance.devops_server.public_ip
}