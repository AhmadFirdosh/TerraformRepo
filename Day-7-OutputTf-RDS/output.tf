output "rds_endpoint" {
    value = aws_db_instance.ahmad_rds.address
}
output "master_rds_address" {
  value = aws_db_instance.ahmad_rds.address
}
output "read_replica_address" {
  value = aws_db_instance.ahmad_rds_replica.address
}