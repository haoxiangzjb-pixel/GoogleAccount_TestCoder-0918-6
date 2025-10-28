# Terraform configuration for a virtual machine (AWS EC2 Instance)

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region
}

# Virtual Machine Resource (EC2 Instance)
resource "aws_instance" "virtual_machine" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = var.vm_name
  }

  key_name = var.key_pair_name

  vpc_security_group_ids = [var.security_group_id]

  subnet_id = var.subnet_id

  user_data = base64encode(var.user_data_script)

  root_block_device {
    volume_type           = "gp3"
    volume_size           = var.disk_size
    delete_on_termination = true
  }

  tags = {
    Name = var.vm_name
  }
}

# Variables for the virtual machine configuration
variable "aws_region" {
  description = "AWS region for the virtual machine"
  type        = string
  default     = "us-west-2"
}

variable "ami_id" {
  description = "AMI ID for the virtual machine"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2
}

variable "instance_type" {
  description = "Instance type for the virtual machine"
  type        = string
  default     = "t3.micro"
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "terraform-vm"
}

variable "key_pair_name" {
  description = "Name of the key pair for SSH access"
  type        = string
  default     = "terraform-key"
}

variable "security_group_id" {
  description = "Security group ID for the virtual machine"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the virtual machine"
  type        = string
}

variable "user_data_script" {
  description = "User data script to run on instance startup"
  type        = string
  default     = "#!/bin/bash\necho 'Hello from Terraform' > /home/ec2-user/hello.txt"
}

variable "disk_size" {
  description = "Root disk size in GB"
  type        = number
  default     = 20
}

# Output the instance ID and public IP
output "instance_id" {
  description = "ID of the virtual machine instance"
  value       = aws_instance.virtual_machine.id
}

output "public_ip" {
  description = "Public IP address of the virtual machine"
  value       = aws_instance.virtual_machine.public_ip
}