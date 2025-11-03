# Basic Terraform configuration to create an AWS instance with a public IP
# Note: This requires AWS provider configuration and appropriate credentials

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# This is a mock resource to simulate an AWS instance with a public IP
# In a real scenario, you would use aws_instance resource
resource "null_resource" "mock_instance" {
  # This is just for demonstration purposes
  triggers = {
    always_run = "${timestamp()}"
  }
}

# Define output for public IP (mocked)
output "public_ip" {
  value = "203.0.113.1"  # Example IP - in real scenario this would come from aws_instance.public_ip
  description = "Public IP address"
}

# For a real AWS instance, the configuration would look like:
/*
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "WebServer"
  }
}

output "public_ip" {
  value       = aws_instance.web_server.public_ip
  description = "Public IP address of the web server"
}
*/