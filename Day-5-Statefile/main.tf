resource "aws_vpc" "main" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "Ahmad_VPC"
    }
}
resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "us-west-2a"
    tags = {
        name = "Public_Subnet_MFA"
    }
}
resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "us-west-2b"
    tags = {
        name = "Private_Subnet_MFA"
    }
}

resource "aws_security_group" "aws_sg" {
    name = "sg_Ahmad_Mfa"
    description = "Allow SSh and http"
    vpc_id = aws_vpc.main.id 
    ingress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
    }
}
data "aws_ami" "amazon_linux" {
    most_recent = true
    owners      = ["amazon"]

    filter {
        name   = "name"
        values = ["al2023-ami-*-x86_64"]
    }

    filter {
        name   = "architecture"
        values = ["x86_64"]
    }

    filter {
        name   = "virtualization-type"
        values = ["hvm"]
    }
}
resource "aws_instance" "public_instance" {
    ami = data.aws_ami.amazon_linux.id
    instance_type = "t3.micro"
    subnet_id = aws_subnet.public_subnet.id
    associate_public_ip_address = true
    vpc_security_group_ids = [aws_security_group.aws_sg.id]
    tags = {
        Name = "Ahmad_Public_Instance"
    }
}