# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - in real usage, you'd specify your cloud provider
    # such as aws, azure, google, etc.
  }
}

# Example virtual machine resource (using a generic format)
# In real usage, you would specify the actual provider's VM resource
resource "null_resource" "virtual_machine" {
  # This is a placeholder resource
  # In actual Terraform, you'd use resources like:
  # aws_instance, azurerm_virtual_machine, google_compute_instance, etc.
  
  triggers = {
    # This ensures the resource is recreated only when these values change
    vm_config = "standard-vm"
  }

  # Provisioners could be added here to configure the VM after creation
  # provisioner "remote-exec" {
  #   # commands to run on the VM
  # }
}

# Example with AWS provider (commented out as example)
/*
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "WebServer"
  }
}
*/