resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = var.vpc_name
    }
}
resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.Public_subnet_cidr
    availability_zone = var.availability_zone1
    tags = {
        name = var.subnet_Public_name
    }
}
resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.Private_subnet_cidr
    availability_zone = var.availability_zone2
    tags = {
        name = var.subnet_Private_name
    }
}