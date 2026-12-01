###cloud vars


variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-d"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network & subnet name"
}


###ssh vars

# variable "vms_ssh_public_root_key" {
#   type        = string
#   default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICwT/V0qmrSz4zSEReJEQyzI2/o2U9CHCAAa7h1LDbYD"
#   description = "ssh-keygen -t ed25519"
# }

variable "metadata" {
  type = map(object({
    serial_port_enable = string
    ssh_keys           = string
  }))

  default = {
    common = {
      serial_port_enable = "1"
      ssh_keys           = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICwT/V0qmrSz4zSEReJEQyzI2/o2U9CHCAAa7h1LDbYD"
    }
  }
}
