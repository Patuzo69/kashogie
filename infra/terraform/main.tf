# Specify the AWS provider
provider "aws" {
  region = "us-east-1"
}

# Create a key pair for SSH
# resource "aws_key_pair" "kashogie_key" {
#  key_name   = "kashogie-key"
#  public_key = file("~/.ssh/kashogie-key.pub")
# }

# Create a security group to allow SSH, HTTP, HTTPS
resource "aws_security_group" "kashogie_sg" {
  name        = "kashogie_sg"
  description = "Allow SSH, HTTP, and HTTPS"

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
}

# Launch an EC2 instance
resource "aws_instance" "kashogie_server" {
  ami           = "ami-0c7217cdde317cfec"  # Ubuntu 22.04 LTS in us-east-1
  instance_type = "t3.micro"
  key_name      = "kashogie-key"
  vpc_security_group_ids = [aws_security_group.kashogie_sg.id]

  tags = {
    Name = "kashogie-server"
  }
}