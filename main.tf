# VPC
resource "aws_vpc" "stuffsy_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "${var.project_name}-vpc"
  }
}

# Pubic subnet
resource "aws_subnet" "stuffsy_public_subnet" {
  vpc_id = aws_vpc.stuffsy_vpc.id
  availability_zone = "us-east-1a"
  cidr_block = "10.0.1.0/24"
  tags = {
    Name = "${var.project_name}-public-subnet"
  }
}

# Private subnet  
resource "aws_subnet" "stuffsy_private_subnet" {
  vpc_id = aws_vpc.stuffsy_vpc.id
  availability_zone = "us-east-1a"
  cidr_block = "10.0.2.0/24"
  tags = {
    Name = "${var.project_name}-private-subnet"
  }
}

# web ec2
resource "aws_instance" "stuffsy_web" {
  ami           = "ami-0f3caa1cf4417e51b" #Amazon-linux-2
  instance_type = "t2.micro"
}

#api ec2
resource "aws_instance" "stuffsy_api" {
  ami           = "ami-0f3caa1cf4417e51b" #Amazon-linux-2
  instance_type = "t2.micro"
}
#cloud file storage
resource "aws_s3_bucket" "stuffsy" {
  bucket = "stuffsy"

  lifecycle {
    prevent_destroy = true
  }
}


# Need to seperate the module