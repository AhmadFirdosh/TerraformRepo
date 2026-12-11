resource "aws_vpc" "my_vpc" {
  cidr_block = var.Vpc-CIDR
  tags = {
    Name = var.Vpc-Name
  }
}
resource "aws_s3_bucket" "mfas-enterprises-998877" {
  bucket = var.S3-Bucket-Name
  acl    = var.S3-Bucket-ACL
  tags = {
    Name = var.S3-Bucket-Name
  }
}