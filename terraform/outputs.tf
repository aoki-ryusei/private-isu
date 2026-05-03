output "server_public_ip" {
  description = "Elastic IP attached to the application server."
  value       = module.instances.server_public_ip
}

output "benchmarker_public_ip" {
  description = "Elastic IP attached to the benchmarker server."
  value       = module.instances.benchmarker_public_ip
}

output "server_private_ip" {
  description = "Private IP of the application server."
  value       = module.instances.server_private_ip
}

output "benchmarker_private_ip" {
  description = "Private IP of the benchmarker server."
  value       = module.instances.benchmarker_private_ip
}
