provider "aws" {
  region = "us-east-1"
}


# Create the RDS instance
resource "aws_vpc" "VPC_Ahmad" {
    cidr_block = "10.0.0.0/16"
    tags = {
        name = "VPC_Ahmad"
    }
}
resource "aws_subnet" "private_subnet1" {
    vpc_id = aws_vpc.VPC_Ahmad.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "us-east-1a"
    tags = {
        name = "Private_Subnet_Ahmad"
    }
}
resource "aws_subnet" "private_subnet2" {
    vpc_id = aws_vpc.VPC_Ahmad.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "us-east-1b"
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
resource "aws_db_instance" "mysql_rds" {
    identifier                  = "my-mysql-db"
    engine                      = "mysql"
    engine_version              = "8.4"
    instance_class              = "db.t3.micro"
    allocated_storage           = 25
    storage_type                = "gp3"
    storage_encrypted           = true
    username                    = "admin"
    password                    = "Passowrd123!"
    db_name                     = "dev"
    #manage_master_user_password = true #This is to strore the password in secret manager and not i n terraform
    db_subnet_group_name        = aws_db_subnet_group.private_subnet_group.name
    vpc_security_group_ids      = [aws_security_group.Ahmad_Rds_Sg.id]
    publicly_accessible         = false
    multi_az                    = false
    backup_retention_period     = 1
    deletion_protection         = false
    skip_final_snapshot         = true
}

# Use null_resource to execute the SQL script from your local machine
# resource "null_resource" "local_sql_exec" {
#   depends_on = [aws_db_instance.mysql_rds]

#   provisioner "local-exec" {
#     command = "mysql -h ${aws_db_instance.mysql_rds.address} -u admin -pPassword123! dev < init.sql"
#   }

#   triggers = {
#     always_run = timestamp()
#   }
# }
resource "null_resource" "run_sql" {
  depends_on = [aws_db_instance.mysql_rds]
  provisioner "local-exec" {
    command = "mysql -h ${aws_db_instance.mysql_rds.address} -u admin -pPassowrd123! dev < init.sql"

  }
  # re-runs when the script or target database changes
  triggers = {
    script_hash = filemd5("init.sql")
    db_host     = aws_db_instance.mysql_rds.address
    db_name     = "dev"
  }
}