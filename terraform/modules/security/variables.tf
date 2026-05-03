variable "name_prefix" {
  description = "Prefix used for Name tags."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the security group."
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block for internal traffic."
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
}
