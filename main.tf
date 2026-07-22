terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_key_pair" "linux_key" {
  key_name   = "terraform-linux-key"
  public_key = file("~/.ssh/id_rsa.pub")
}

resource "aws_security_group" "linux_sg" {
  name   = "terraform-linux-sg"
  vpc_id = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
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

resource "aws_instance" "linux_vm" {
  count = 2

  ami           = "ami-0014ce3e52359afbd"
  instance_type = var.instance_type

  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.linux_sg.id]

  key_name = aws_key_pair.linux_key.key_name

  tags = {
    Name = "Linux-VM-${count.index + 1}"
  }
}

