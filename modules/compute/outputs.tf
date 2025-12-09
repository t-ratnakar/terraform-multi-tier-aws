output "app_sg_id" {
  description = "Security group ID for app instances"
  value       = aws_security_group.app_sg.id
}

output "app_instance_id" {
  description = "ID of the app EC2 instance"
  value       = aws_instance.app.id
}

output "app_public_ip" {
  description = "Public IP of the app instance"
  value       = aws_instance.app.public_ip
}

output "app_public_dns" {
  description = "Public DNS of the app instance"
  value       = aws_instance.app.public_dns
}
