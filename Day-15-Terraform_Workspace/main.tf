
resource "aws_vpc" "test-vpc" {
    cidr_block = "10.0.0.0/24"

    tags = {
        Name = "test-vpc"
    }
}

resource "aws_subnet" "test-pub-1" {
    cidr_block = "10.0.0.0/24"
    vpc_id = aws_vpc.test-vpc.id

    tags = {
        Name = "test-subnet-1"
    }
}