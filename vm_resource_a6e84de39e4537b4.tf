# Terraform configuration for a virtual machine

# Define the provider (AWS in this example)
provider "aws" {
  region = "us-west-2"
}

# Define variables
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the instance"
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
}

# Virtual Machine Resource
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "terraform-vm"
  }
}

# Output the public IP of the VM
output "vm_public_ip" {
  value = aws_instance.vm.public_ip
}
