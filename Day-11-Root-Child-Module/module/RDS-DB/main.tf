resource "aws_db_subnet_group" "subnet_sg" {
  name       = var.my_subnet_grp
  subnet_ids = var.private_subnet_ids
  
  tags = {
    Name = var.subnet-grp-name
  }
}

resource "aws_db_instance" "mysql" {
    identifier                  = var.rds_identifier
    engine                      = var.sql_engine_name
    engine_version              = var.engine_version
    instance_class              = var.instance_class
    allocated_storage           = var.storage_allocated
    storage_type                = var.storage_type
    storage_encrypted           = var.storage_encrypt
    username                    = var.user_name
    password                    = var.password
    #manage_master_user_password = true #This is to strore the password in secret manager and not i n terraform
    db_subnet_group_name        = aws_db_subnet_group.subnet_sg.name
    vpc_security_group_ids      = [var.rds_security_group_id]
    publicly_accessible         = var.publicly_accessible
    multi_az                    = var.multi-az
    backup_retention_period     = var.backup-reten-period
    deletion_protection         = var.deletion-protect
    skip_final_snapshot         = var.final-snap-skip
}