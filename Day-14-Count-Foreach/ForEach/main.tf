terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}
provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "new_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "Ahmad_VPC"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.new_vpc.id
  cidr_block        = "10.0.0.0/24"
  availability_zone = "us-east-1a"
  tags = {
    name = "Public_Subnet_MFA"
  }
}
resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.new_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1b"
  tags = {
    name = "Private_Subnet_MFA"
  }
}
variable "server-name" {
    type = list(string)
    default = ["Dev","Test","Stag","Prod"] 
}
resource "aws_instance" "name" {
    subnet_id     = aws_subnet.public_subnet.id
    ami           = "ami-00be561c77abfcb70"
    instance_type = "t3.micro"
    for_each = toset(var.server-name)

    tags = {
        Name = each.key
    }
  
}
