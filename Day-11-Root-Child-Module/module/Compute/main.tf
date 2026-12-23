resource "aws_vpc" "my_vpc" {
    cidr_block = var.vpc_cidr_block
    enable_dns_support   = var.enable_dns_support
    enable_dns_hostnames = var.enable_dns_hostnames
    
    tags = {
        name = var.vpc_name
    }
}
resource "aws_subnet" "my_public_subnet1" {
    vpc_id                  = aws_vpc.my_vpc.id
    cidr_block              = var.public_subnet1_cidr
    availability_zone       = var.availability_zone1

    tags = {
         Name = var.public_subnet_name1 
         }
}
resource "aws_subnet" "my_public_subnet2" {
    vpc_id                  = aws_vpc.my_vpc.id
    cidr_block              = var.public_subnet2_cidr
    availability_zone       = var.availability_zone2

    tags = {
         Name = var.public_subnet_name2
         }
}
resource "aws_subnet" "my_private_subnet1" {
    vpc_id                  = aws_vpc.my_vpc.id
    cidr_block              = var.private_subnet1_cidr
    availability_zone       = var.availability_zone1

    tags = {
         Name = var.private_subnet_name1
         }
}
resource "aws_subnet" "my_private_subnet2" {
    vpc_id                  = aws_vpc.my_vpc.id
    cidr_block              = var.private_subnet2_cidr
    availability_zone       = var.availability_zone2

    tags = {
         Name = var.private_subnet_name2
         }
}
resource "aws_security_group" "rds" {
  name        = var.rds-sg-name
  description = "Security group for RDS MySQL"
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    description     = "MySQL from app"
    from_port       = var.from-port
    to_port         = var.from-port
    protocol        = var.db-sg-protocol1
  }

  tags = {
    Name = var.rds-sg-tag
  }
}
output "rds_security_group_id" {
   value = aws_security_group.rds.id
}

output "private_subnet_ids" {
   value = [
     aws_subnet.my_private_subnet1.id,
     aws_subnet.my_private_subnet2.id,
   ]
}