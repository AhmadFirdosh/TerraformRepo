#1. VPC creation
resource "aws_vpc" "my_vpc" {
  cidr_block = var.Vpc-CIDR
  tags = {
    Name = var.Vpc-Name
  }
}

#2. Public Subnet
resource "aws_subnet" "MSFA-pub-subnet" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.Public-Subnet-CIDR
  availability_zone       = var.Availability-Zone
  tags = {
    Name = var.Public-Subnet-Name
  }
}

#3. Private Subnet
resource "aws_subnet" "MSFA-pvt-subnet" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = var.Private-Subnet-CIDR
  availability_zone = var.Availability-Zone
  tags = {
    Name = var.Private-Subnet-Name
  }
}
#4. Internet Gateway
resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = var.Igw-Name
  }
}
#5. Elastic IP for NAT Gateway
resource "aws_eip" "nat_eip" {
  domain = var.Elastic-ip-Domain
  tags = {
    Name = var.Nat-Eip-Name
  }
}
#6. NAT Gateway
resource "aws_nat_gateway" "MSFA-nat-gate" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.MSFA-pub-subnet.id
  depends_on = [aws_internet_gateway.my_igw]
  tags = {
    Name = var.Nat-Gateway-Name
  }
}
#7. Public Route Table
resource "aws_route_table" "MSFA-rt-pub" {
  vpc_id = aws_vpc.my_vpc.id
  route {
    cidr_block = var.Public-RT-Cidr
    gateway_id = aws_internet_gateway.my_igw.id
  }
  tags = {
    Name = var.Public-RT-Name
  }
}

#8. Private Route Table
resource "aws_route_table" "MSFA-rt-pvt" {
  vpc_id = aws_vpc.my_vpc.id
  route {
    cidr_block     = var.Public-RT-Cidr
    nat_gateway_id = aws_nat_gateway.MSFA-nat-gate.id
  }
  tags = {
    Name = var.Private-RT-Name
  }
}

#9. Public Subnet Association
resource "aws_route_table_association" "pub_subnet_association" {
  subnet_id      = aws_subnet.MSFA-pub-subnet.id
  route_table_id = aws_route_table.MSFA-rt-pub.id
}
#10. Private Subnet Association
resource "aws_route_table_association" "pvt_subnet_association" {
  subnet_id      = aws_subnet.MSFA-pvt-subnet.id
  route_table_id = aws_route_table.MSFA-rt-pvt.id
}
#11. Security Group
resource "aws_security_group" "MSFA-Sg-1" {
  name        = var.Security-Group-Name
  description = var.Security-Group-Description
  vpc_id      = aws_vpc.my_vpc.id
  ingress {
    description = var.Security-Group-Ingress-Description1
    protocol    = var.ingress-protocol1
    from_port   = var.ingress-from-port1
    to_port     = var.ingress-to-port1
    cidr_blocks = var.ingress-cidr-blocks1
  }
  ingress {
    description = var.Security-Group-Ingress-Description2
    protocol    = var.ingress-protocol2
    from_port   = var.ingress-from-port2
    to_port     = var.ingress-to-port2
    cidr_blocks = var.ingress-cidr-blocks2
  }
  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = var.Sg1-tags-Name
  }
}

#12. EC2 Instance
resource "aws_instance" "MSFA-Pub-server" {
  ami                         = var.Instance-AMI
  instance_type               = var.Instance-Type
  subnet_id                   = aws_subnet.MSFA-pub-subnet.id
  vpc_security_group_ids      = [aws_security_group.MSFA-Sg-1.id]
  associate_public_ip_address = true
  tags = {
    Name = var.Instance-Name
  }
}