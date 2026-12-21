module "Ahmad_Dev" {
  source = "../Day-9-Main_Terraform_Module"  #ec2 and s3 bucket module

  region   = "us-east-1"
  vpc_cidr = "10.0.0.0/16"
  vpc_name = "Ahmad_Vpc"
  availability_zone1 = "us-east-1a"
  availability_zone2 = "us-east-1b"
  Public_subnet_cidr = "10.0.0.0/24"
  Private_subnet_cidr = "10.0.1.0/24"
  subnet_Public_name = "Ahmad_Pub_Subnet"
  subnet_Private_name = "Ahmad_Priv_Subnet"
}