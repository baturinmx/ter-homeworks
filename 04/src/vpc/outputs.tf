output "network_id" {
  description = "ID of the VPC network"
  value       = yandex_vpc_network.network.id
}

output "subnet" {
  description = "Created VPC subnet resource"
  value       = yandex_vpc_subnet.subnet
}
