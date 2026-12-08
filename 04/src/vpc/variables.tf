variable "env_name" {
  description = "Name used for the VPC network and subnet"
  type        = string
}

variable "zone" {
  description = "Availability zone for the subnet"
  type        = string
}

variable "v4_cidr_blocks" {
  description = "IPv4 CIDR blocks assigned to the subnet"
  type        = list(string)
}
