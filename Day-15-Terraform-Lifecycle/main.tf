
resource "aws_vpc" "test-vpc" {
    cidr_block = "10.0.0.0/16"

    tags = {
        Name = "test-vpc"
    }
    lifecycle {
        create_before_destroy = true #this attribute will create the new object first and then destroy the old one
        ignore_changes = [tags] #This means that Terraform will never update the object but will be able to create or destroy it.
    }
}

resource "aws_subnet" "test-PubSub-1" {
    cidr_block = "10.0.0.0/24"
    vpc_id = aws_vpc.test-vpc.id

    tags = {
        Name = "test-PubSubnet-1"
    }
    lifecycle {
        create_before_destroy = true #this attribute will create the new object first and then destroy the old one 
        ignore_changes = [tags] #This means that Terraform will never update the object but will be able to create or destroy it.
    }
}
resource "aws_subnet" "test-PubSub-2" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.test-vpc.id

    tags = {
        Name = "test-PubSubnet-2"
    }
    lifecycle {
        create_before_destroy = true  #this attribute will create the new object first and then destroy the old one
        ignore_changes = [tags] #This means that Terraform will never update the object but will be able to create or destroy it.
    }
}

# lifecycle {
#     prevent_destroy = true  #Terraform will error when it attempts to destroy a resource when this is set to true:

# }