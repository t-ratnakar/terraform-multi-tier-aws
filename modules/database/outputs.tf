output "db_endpoint" {
  description = "Database endpoint hostname"
  value       = aws_db_instance.this.address
}

output "db_sg_id" {
  description = "Security group ID for the DB"
  value       = aws_security_group.db_sg.id
}
