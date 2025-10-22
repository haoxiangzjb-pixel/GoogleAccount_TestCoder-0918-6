# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this could be aws, azure, google, etc.
    # For this example, I'll use a generic structure
  }
}

# Example virtual machine resource (using AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
  
  # Additional configuration as needed
  key_name               = "my-key-pair"
  vpc_security_group_ids = ["sg-12345678"]
  subnet_id              = "subnet-12345678"
  
  # User data script (optional)
  user_data = <<-EOF
              #!/bin/bash
              echo "Hello, World" > /home/ec2-user/hello.txt
              EOF
}

# Output the instance ID
output "instance_id" {
  value = aws_instance.example_vm.id
}

# Output the public IP
output "public_ip" {
  value = aws_instance.example_vm.public_ip
}