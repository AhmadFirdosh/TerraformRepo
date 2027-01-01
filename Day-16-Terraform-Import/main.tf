provider "aws" {
  region = "us-east-1"
}
resource "aws_subnet" "project-subnet-public1-us-east-1a" {
    vpc_id = "vpc-0252781b0d3345a34"
    #this is the subnet that we are going to import into Terraform
}
resource "aws_subnet" "project-subnet-private1-us-east-1a" {
    vpc_id = "vpc-0252781b0d3345a34"
    #this is the subnet that we are going to import into Terraform
}