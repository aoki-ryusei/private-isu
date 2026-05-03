variable "name_prefix" {
  description = "Prefix used for Name tags."
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for the public subnet."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "192.168.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "192.168.1.0/24"
}

variable "common_tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
}
