
resource "aws_vpc" "my_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = var.vpc_name
  }
}
# data "aws_availability_zones" "AZ1" {
#     state = "available"
#     name = var.availability_zone1
# }
# data "aws_availability_zones" "AZ2" {
#     state = "available"
#     name = var.availability_zone2
# }
resource "aws_subnet" "public_subnet1" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = var.public_subnet1_cidr
  availability_zone = var.availability_zone1
  tags = {
    Name = var.subnet_Public-1_name
  }
}
resource "aws_subnet" "public_subnet2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = var.public_subnet2_cidr
  availability_zone = var.availability_zone2
  tags = {
    Name = var.subnet_Public-2_name
  }
}
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = { Name = "my_vpc-igw" }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.my_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = { Name = "public-rt" }
}

resource "aws_route_table_association" "public_subnet1" {
  subnet_id      = aws_subnet.public_subnet1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_subnet2" {
  subnet_id      = aws_subnet.public_subnet2.id
  route_table_id = aws_route_table.public.id
}
# Attach this group to your application (EC2, ECS, Lambda, etc.)
resource "aws_security_group" "app" {
  name   = "My-app-sg"
  vpc_id = aws_vpc.my_vpc.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_security_group" "rds" {
  name   = "my-rds-sg"
  vpc_id = aws_vpc.my_vpc.id

  ingress {
    description     = "MySQL from app"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }

  dynamic "ingress" {
    for_each = var.my_ip_cidr == "" ? [] : [var.my_ip_cidr]
    content {
      description = "MySQL from my IP"
      from_port   = 3306
      to_port     = 3306
      protocol    = "tcp"
      cidr_blocks = [ingress.value]
    }
  }
}

resource "aws_security_group" "redis" {
  name   = "my-redis-sg"
  vpc_id = aws_vpc.my_vpc.id

  ingress {
    description     = "Redis from app"
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.app.id]
  }
}
# ---------- Secrets ----------
resource "random_password" "db" {
  length  = 24
  special = false
}

resource "random_password" "redis" {
  length  = 32
  special = false
}

resource "aws_secretsmanager_secret" "db" {
  name = "${var.vpc_name}/db-password"
}

resource "aws_secretsmanager_secret_version" "db" {
  secret_id     = aws_secretsmanager_secret.db.id
  secret_string = random_password.db.result
}

resource "aws_secretsmanager_secret" "redis" {
  name = "${var.vpc_name}/redis-token"
}

resource "aws_secretsmanager_secret_version" "redis" {
  secret_id     = aws_secretsmanager_secret.redis.id
  secret_string = random_password.redis.result
}
# ---------- MySQL primary ----------
resource "aws_db_subnet_group" "my_vpc" {
  name       = "${var.vpc_name}-db-subnets"
  subnet_ids = [aws_subnet.public_subnet1.id, aws_subnet.public_subnet2.id]
}

resource "aws_db_instance" "primary" {
  identifier     = "${var.vpc_name}-mysql-primary"
  engine         = "mysql"
  engine_version = "8.4"
  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 20
  storage_type          = "gp3"
  storage_encrypted     = true

  db_name  = "appdb"
  username = "admin"
  password = random_password.db.result

  db_subnet_group_name   = aws_db_subnet_group.my_vpc.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = var.my_ip_cidr != ""
  multi_az               = false

  backup_retention_period = 1 # must be above 0 for a replica
  deletion_protection     = false
  skip_final_snapshot     = true
  depends_on              = [aws_internet_gateway.igw]
}
# ---------- MySQL read replica ----------
resource "aws_db_instance" "reader" {
  identifier          = "${var.vpc_name}-mysql-reader"
  replicate_source_db = aws_db_instance.primary.identifier
  instance_class      = "db.t3.micro"
  storage_encrypted   = true

  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = var.my_ip_cidr != ""
  skip_final_snapshot    = true
}
# ---------- Redis (single node) ----------
resource "aws_elasticache_subnet_group" "redis" {
  name       = "${var.vpc_name}-redis-subnets"
  subnet_ids = [aws_subnet.public_subnet1.id, aws_subnet.public_subnet2.id]
}
resource "aws_elasticache_replication_group" "redis" {
  replication_group_id = "${var.vpc_name}-redis"
  description          = "Redis cache for ${var.vpc_name}"

  engine         = "redis"
  engine_version = "7.1"
  node_type      = "cache.t4g.micro"
  port           = 6379

  num_cache_clusters         = 1
  automatic_failover_enabled = false
  multi_az_enabled           = false

  subnet_group_name  = aws_elasticache_subnet_group.redis.name
  security_group_ids = [aws_security_group.redis.id]

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true
  auth_token                 = random_password.redis.result
}
