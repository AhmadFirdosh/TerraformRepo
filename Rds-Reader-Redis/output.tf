output "vpc_id" {
  value = aws_vpc.my_vpc.id
}

output "public_subnet_ids" {
  value = [aws_subnet.public_subnet1.id, aws_subnet.public_subnet2.id]
}

output "app_security_group_id" {
  value = aws_security_group.app.id
}

output "db_writer_endpoint" {
  value = aws_db_instance.primary.endpoint
}

output "db_reader_endpoint" {
  value = aws_db_instance.reader.endpoint
}

output "redis_endpoint" {
  value = aws_elasticache_replication_group.redis.primary_endpoint_address
}

output "db_secret_arn" {
  value = aws_secretsmanager_secret.db.arn
}

output "redis_secret_arn" {
  value = aws_secretsmanager_secret.redis.arn
}