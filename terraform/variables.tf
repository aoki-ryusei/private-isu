variable "aws_region" {
  description = "AWS region to deploy the infrastructure into."
  type        = string
  default     = "ap-northeast-1"
}

variable "aws_profile" {
  description = "Shared config/credentials profile name used by the AWS provider."
  type        = string
  default     = null
}

variable "availability_zone" {
  description = "Availability zone for the public subnet."
  type        = string
  default     = "ap-northeast-1a"
}

variable "server_instance_type" {
  description = "Instance type for the application server."
  type        = string
  default     = "c6i.large"
}

variable "benchmarker_instance_type" {
  description = "Instance type for the benchmarker server."
  type        = string
  default     = "c6i.xlarge"
}

variable "server_ami_id" {
  description = "AMI ID for the application server."
  type        = string
  default     = "ami-002d61d6436f85f12"
}

variable "server_private_ip" {
  description = "Private IP address for the application server."
  type        = string
  default     = "192.168.1.10"
}

variable "benchmarker_ami_id" {
  description = "AMI ID for the benchmarker server."
  type        = string
  default     = "ami-002d61d6436f85f12"
}

variable "benchmarker_private_ip" {
  description = "Private IP address for the benchmarker server."
  type        = string
  default     = "192.168.1.20"
}

variable "common_tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
  default = {
    Project = "private-isu"
    Managed = "terraform"
  }
}
