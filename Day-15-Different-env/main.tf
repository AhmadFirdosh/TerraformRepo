resource "aws_vpc" "default-vpc" {
    provider = aws.My-default
    cidr_block = "10.0.0.0/16" 
    tags = {
        Name = "default-vpc"
    }
    lifecycle {
        create_before_destroy = true #this attribute will create the new object first and then destroy the old one
        ignore_changes = [tags] #This means that Terraform will never update the object but will be able to create or destroy it.
    }
}

resource "aws_vpc" "test-vpc" {
    provider = aws.My-dev
    cidr_block = "10.0.0.0/16" 
    tags = {
        Name = "test-vpc"
    }
    lifecycle {
        create_before_destroy = true #this attribute will create the new object first and then destroy the old one
        ignore_changes = [tags] #This means that Terraform will never update the object but will be able to create or destroy it.
    }
}
