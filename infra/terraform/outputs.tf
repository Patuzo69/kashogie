output "ec2_public_ip" {
  description = "Public IP address of the Kashogie EC2 instance"
  value       = aws_instance.kashogie_server.public_ip
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.kashogie_server.id
}

output "availability_zone" {
  description = "AWS Availability Zone of the EC2 instance"
  value       = aws_instance.kashogie_server.availability_zone
}