variable "name_prefix" {
  description = "Prefix used for Name tags."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the instances."
  type        = string
}

variable "security_group_id" {
  description = "Security group ID attached to the instances."
  type        = string
}

variable "server_ami_id" {
  description = "AMI ID for the application server."
  type        = string
}

variable "server_instance_type" {
  description = "Instance type for the application server."
  type        = string
}

variable "server_private_ip" {
  description = "Private IP address for the application server."
  type        = string
}

variable "benchmarker_ami_id" {
  description = "AMI ID for the benchmarker server."
  type        = string
}

variable "benchmarker_instance_type" {
  description = "Instance type for the benchmarker server."
  type        = string
}

variable "benchmarker_private_ip" {
  description = "Private IP address for the benchmarker server."
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
}
