output "server_public_ip" {
  description = "Elastic IP attached to the application server."
  value       = aws_eip.server.public_ip
}

output "benchmarker_public_ip" {
  description = "Elastic IP attached to the benchmarker server."
  value       = aws_eip.benchmarker.public_ip
}

output "server_private_ip" {
  description = "Private IP of the application server."
  value       = aws_instance.server.private_ip
}

output "benchmarker_private_ip" {
  description = "Private IP of the benchmarker server."
  value       = aws_instance.benchmarker.private_ip
}
