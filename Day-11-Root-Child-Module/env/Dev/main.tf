module "Ahmad_Dev" {
source = "../../module/Compute"

  vpc_cidr_block = "10.0.0.0/16"
  vpc_name = "Ahmad-Vpc"
  enable_dns_support = true
  enable_dns_hostnames = true
  availability_zone1 = "us-east-1a"
  availability_zone2 = "us-east-1b"
  public_subnet1_cidr = "10.0.0.0/24"
  public_subnet2_cidr = "10.0.2.0/24"
  private_subnet1_cidr = "10.0.1.0/24"
  private_subnet2_cidr = "10.0.3.0/24"
  public_subnet_name1 = "Ahmad-Public-Subnet1"
  public_subnet_name2 = "Ahmad-Public-Subnet2"
  private_subnet_name1 = "Ahmad-Private-Subnet1"
  private_subnet_name2 = "Ahmad-Private-Subnet2"
  rds-sg-name = "rds-sg"
  from-port = 3306
  db-sg-protocol1 = "tcp"
  rds-sg-tag = "rds-sg"
}

module "RDS_Dev" {
  source = "../../module/RDS-DB"

  my_subnet_grp = "my-subnet-group"
  subnet-grp-name = "ahmad-subnet-group"
  rds_identifier = "ahmad-mysql-db"
  sql_engine_name = "mysql"
  engine_version = "8.4"
  instance_class = "db.t4g.micro"
  storage_allocated = 20
  db_name = "appdb"
  storage_type = "gp3"
  storage_encrypt = true
  user_name = "admin"
  password = "nareshit123"
  rds_security_group_id = module.Ahmad_Dev.rds_security_group_id
  private_subnet_ids = module.Ahmad_Dev.private_subnet_ids
  publicly_accessible = false
  multi-az = false
  deletion-protect = false
  backup-reten-period = 1
  final-snap-skip = false
}