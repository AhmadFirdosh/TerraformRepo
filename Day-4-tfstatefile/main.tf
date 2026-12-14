resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = var.vpc_name
    }
}
resource "aws_subnet" "public" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.subnet_cidr
    availability_zone = var.availability_zone1
    tags = {
        Name = var.subnet_Public_name
    }
}
resource "aws_subnet" "private" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.1.0/24"
    availability_zone = var.availability_zone2
    tags = {
        Name = "Ahmad_Private_Subnet"
    }
}
resource "aws_instance" "public_instance" {
    ami = "ami-0a2eca9ccbfc264a8"
    instance_type = "t3.micro"
    subnet_id = aws_subnet.public.id
  associate_public_ip_address = true

    tags = {
        Name = var.public_instance_name
    }
}
resource "aws_instance" "private_instance" {
    ami = var.ami_id
    instance_type = "t8i.micro"
    subnet_id = aws_subnet.private.id
  associate_public_ip_address = true

    tags = {
        Name = var.private_instance_name
    }
}