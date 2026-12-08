###cloud vars
variable "token" {
  type        = string
  sensitive   = true
  description = "Yandex Cloud IAM token"
}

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
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "availability_zones" {
  type        = list(string)
  default     = ["ru-central1-a", "ru-central1-d", "ru-central1-e"]
  description = "Availability zones used to spread virtual machines and their disks"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.0.0/16"]
  description = "VPC address range from which one subnet is created per availability zone"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

variable "web_vm_count" {
  type        = number
  default     = 2
  description = "Number of web virtual machines"
}

variable "web_vm_prefix" {
  type        = string
  default     = "web"
  description = "Prefix for web virtual machine names"
}

variable "web_vm_profile" {
  type = object({
    cpu  = number
    ram  = number
    disk = number
  })
  default = {
    cpu  = 2
    ram  = 2
    disk = 10
  }
  description = "Compute and boot disk settings for web virtual machines"
}

variable "vm_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Yandex Compute Cloud platform for virtual machines"
}

variable "vm_image_family" {
  type        = string
  default     = "ubuntu-2204-lts"
  description = "Image family used to create virtual machine boot disks"
}

variable "vm_boot_disk_type" {
  type        = string
  default     = "network-hdd"
  description = "Type of virtual machine boot disk"
}

variable "vm_core_fraction" {
  type        = number
  default     = 20
  description = "Baseline CPU performance as a percentage"
}

variable "vm_preemptible" {
  type        = bool
  default     = true
  description = "Whether virtual machines are preemptible"
}

variable "vm_assign_public_ip" {
  type        = bool
  default     = true
  description = "Whether to assign public IP addresses for Ansible access"
}

variable "vm_ssh_user" {
  type        = string
  default     = "ubuntu"
  description = "Default Linux user for SSH key metadata"
}

variable "storage_disk_count" {
  type        = number
  default     = 3
  description = "Number of additional disks attached to the storage VM"
}

variable "storage_disk_size" {
  type        = number
  default     = 1
  description = "Size in GB of each additional storage disk"
}

variable "storage_vm_profile" {
  type = object({
    cpu  = number
    ram  = number
    disk = number
  })
  default = {
    cpu  = 2
    ram  = 2
    disk = 10
  }
  description = "Compute and boot disk settings for the storage virtual machine"
}

variable "storage_vm_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "Availability zone for the storage VM and its attached disks"
}

variable "database_vm_zones" {
  type        = map(string)
  default = {
    main    = "ru-central1-e"
    replica = "ru-central1-e"
  }
  description = "Availability zone for each database VM"
}

variable "web_vm_zone" {
  type        = string
  default     = "ru-central1-d"
  description = "Availability zone for the identical web VMs"
}

variable "database_vm_disk_types" {
  type = map(string)
  default = {
    main    = "network-hdd"
    replica = "network-ssd"
  }
  description = "Boot disk type for each database VM"
}

variable "each_vm" {
  type = list(object({
    vm_name     = string
    cpu         = number
    ram         = number
    disk_volume = number
  }))
  default = [
    {
      vm_name     = "main"
      cpu         = 4
      ram         = 8
      disk_volume = 20
    },
    {
      vm_name     = "replica"
      cpu         = 2
      ram         = 2
      disk_volume = 10
    }
  ]
  description = "Compute and boot disk settings for database virtual machines"
}
