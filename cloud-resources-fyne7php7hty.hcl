# 随机生成的云资源定义文件
# HCL (HashiCorp Configuration Language) 格式

# 变量定义
variable "project_name" {
  description = "项目名称"
  type        = string
  default     = "demo-project"
}

variable "environment" {
  description = "环境类型"
  type        = string
  default     = "dev"
}

# 模拟云提供商配置
provider "aws" {
  region = "us-east-1"
}

# 虚拟网络定义
resource "aws_vpc" "app_vpc" {
  cidr_block           = "10.100.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${var.project_name}-${var.environment}-vpc"
    Environment = var.environment
  }
}

# 子网定义
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.app_vpc.id
  cidr_block              = "10.100.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-${var.environment}-public-subnet"
    Environment = var.environment
  }
}

# 云实例定义
resource "aws_instance" "app_server" {
  count         = 2
  ami           = "ami-0abcdef1234567890"  # 示例AMI ID
  instance_type = "t3.small"
  subnet_id     = aws_subnet.public_subnet.id

  tags = {
    Name = "${var.project_name}-${var.environment}-app-server-${count.index + 1}"
    Environment = var.environment
  }
}

# 安全组定义
resource "aws_security_group" "app_sg" {
  name_prefix = "${var.project_name}-${var.environment}-"
  vpc_id      = aws_vpc.app_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-security-group"
    Environment = var.environment
  }
}

# 输出定义
output "vpc_id" {
  description = "创建的VPC ID"
  value       = aws_vpc.app_vpc.id
}

output "subnet_id" {
  description = "创建的子网ID"
  value       = aws_subnet.public_subnet.id
}

output "instance_ids" {
  description = "创建的实例ID列表"
  value       = aws_instance.app_server[*].id
}

output "security_group_id" {
  description = "创建的安全组ID"
  value       = aws_security_group.app_sg.id
}