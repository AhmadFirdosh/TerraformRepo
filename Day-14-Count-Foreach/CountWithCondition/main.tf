terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}
variable "aws_region" {
  description = "The region in which to create the infrastructure"
  type        = string
  nullable    = false
  default     = "us-east-1" #here we need to define either us-west-1 or eu-west-2 if i give other region will get error 
  validation {
    condition = var.aws_region == "us-east-1" || var.aws_region == "ap-south-1"
    error_message = "The variable 'aws_region' must be one of the following regions: us-east-1, ap-south-1"
  }
}

provider "aws" {
  region = var.aws_region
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
    default = ["Dev"] 
}
resource "aws_instance" "name" {
    subnet_id     = aws_subnet.public_subnet.id
    ami           = "ami-00be561c77abfcb70"
    instance_type = "t3.micro"
    associate_public_ip_address = true
    for_each = toset(var.server-name)

    tags = {
        Name = each.key
    }
  
}

## Example-2
variable "create_bucket" {
  type    = bool #true or false
  default =  false
}

resource "aws_s3_bucket" "example" {
  count  = var.create_bucket ? 1 : 0
  bucket = "my-terraform-example"
}

## Example-3
# variable "environment" {
#   type    = string
#   default = "prod"
# }

# resource "aws_instance" "example" {
#   count         = var.environment == "prod" ? 3 : 1
#   ami           = "ami-123456"
#   instance_type = "t2.micro"

#   tags = {
#     Name = "example-${count.index}"
#   }
# }
