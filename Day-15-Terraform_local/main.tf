locals {
    region = "us-east-1"
    vpc_cidr_block = "10.0.0.0/18"
    vpc_name = "My-Vpc"
    subnet1_cidr ="10.0.0.0/24"
    subnet2_cidr ="10.0.1.0/24"
    public_subnet1_name = "test-pubsubnet-1"
    private_subnet1_name = "test-privsubnet1"
}

resource "aws_vpc" "test-vpc" {
    cidr_block = local.vpc_cidr_block

    tags = {
        Name = local.vpc_name
    }
}

resource "aws_subnet" "test-pubsubnet-1" {
    cidr_block = local.subnet1_cidr
    vpc_id = aws_vpc.test-vpc.id

    tags = {
        Name = local.public_subnet1_name
    }
}
resource "aws_subnet" "test-privsubnet-1" {
    cidr_block = local.subnet2_cidr
    vpc_id = aws_vpc.test-vpc.id

    tags = {
        Name = local.private_subnet1_name
    }
}