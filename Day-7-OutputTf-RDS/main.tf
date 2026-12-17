resource "aws_vpc" "VPC_Ahmad" {
    cidr_block = "10.0.0.0/16"
    tags = {
        name = "VPC_Ahmad"
    }
}
resource "aws_subnet" "private_subnet1" {
    vpc_id = aws_vpc.VPC_Ahmad.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "us-west-2a"
    tags = {
        name = "Private_Subnet_Ahmad"
    }
}
resource "aws_subnet" "private_subnet2" {
    vpc_id = aws_vpc.VPC_Ahmad.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "us-west-2b"
    tags = {
        name = "Private_Subnet_Ahmad"
    }
}
resource "aws_db_subnet_group" "private_subnet_group" {
  name = "private-subnet-group"
  subnet_ids = [ aws_subnet.private_subnet1.id,aws_subnet.private_subnet2.id]
  tags = {
    Name = "Private-RDS-Subnet-Group"
  }
}
resource "aws_security_group" "Ahmad_Rds_Sg" {
    name = "ahmad_rds_sg"
    description = "Security group for RDS instance"
    vpc_id = aws_vpc.VPC_Ahmad.id
    ingress {
        from_port = 3306
        to_port =3306
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port =0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
resource "aws_db_instance" "ahmad_rds" {
    identifier                  = "ahmad-rds"
    engine                      = "mysql"
    engine_version              = "8.4"
    instance_class              = "db.t3.micro"
    allocated_storage           = 25
    storage_type                = "gp3"
    storage_encrypted           = true
    username                    = "admin"
    password                    = "nareshit123"
    #manage_master_user_password = true #This is to strore the password in secret manager and not i n terraform
    db_subnet_group_name        = aws_db_subnet_group.private_subnet_group.name
    vpc_security_group_ids      = [aws_security_group.Ahmad_Rds_Sg.id]
    publicly_accessible         = false
    multi_az                    = false
    backup_retention_period     = 1
    deletion_protection         = false
    skip_final_snapshot         = true
}
resource "aws_db_instance" "ahmad_rds_replica" {
    identifier                  = "ahmad-rds-replica"
    engine                      = "mysql"
    engine_version              = "8.4"
    instance_class              = "db.t3.micro"
    allocated_storage           = 20
    storage_type                = "gp3"
    storage_encrypted           = true
    username                    = "admin"
    password                    = "nareshit123"
    db_subnet_group_name        = aws_db_subnet_group.private_subnet_group.name
    vpc_security_group_ids      = [aws_security_group.Ahmad_Rds_Sg.id]
    publicly_accessible         = false
    multi_az                    = false
    backup_retention_period     = 1
    deletion_protection         = false
    skip_final_snapshot         = true
}