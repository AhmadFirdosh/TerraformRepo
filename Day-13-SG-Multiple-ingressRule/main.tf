variable "allowed_cidr" {
  description = "Trusted IPv4 CIDR allowed to access the security group"
  type        = string
}

locals {
  ports = [22, 80, 443, 8080, 9000, 3000, 8082, 8081, 3306, 5000, 3369]
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "Ahmad_VPC"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.0.0/24"
  availability_zone = "us-east-1a"
  tags = {
    name = "Public_Subnet_MFA"
  }
}
resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1b"
  tags = {
    name = "Private_Subnet_MFA"
  }
}

#Same cidr with different port
# resource "aws_security_group" "aws_sg" {
#   name        = "sg_Ahmad_Mfa"
#   description = "Allow SSh and http"
#   vpc_id      = aws_vpc.main.id
#   ingress = [
#     for port in [22, 80, 443, 8080, 9000, 3000, 8082, 8081, 3306, 5000, 3369] : {
#     description      = "inbound rules"
#     from_port        = port
#     to_port          = port
#     protocol         = "tcp"
#     cidr_blocks      = ["0.0.0.0/0"]
#     ipv6_cidr_blocks = []
#     prefix_list_ids  = []
#     security_groups  = []
#     self             = false
#   }]


#   egress = [
#     {
#       description      = "outbound rules"
#       from_port        = 0
#       to_port          = 0
#       protocol         = "-1"
#       cidr_blocks      = ["0.0.0.0/0"]
#       ipv6_cidr_blocks = []
#       prefix_list_ids  = []
#       security_groups  = []
#       self             = false
#     }
#   ]
# }

#Same port with different cidr
variable "allowed_cidrs" {
  type    = list(string)
  default = ["10.0.0.0/24", "10.0.1.0/24", "192.168.1.0/24"]
}

resource "aws_security_group" "my_sg" {
  name   = "ahmad_sg"
  vpc_id = aws_vpc.main.id   

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}