resource "yandex_vpc_network" "develop" {
  name = var.vpc_name
}

locals {
  subnet_cidrs = {
    for index, zone in var.availability_zones : zone => cidrsubnet(var.default_cidr[0], 8, index + 1)
  }
  web_vm_zones = [
    for _ in range(var.web_vm_count) :
    var.web_vm_zone
  ]
}

moved {
  from = yandex_vpc_subnet.develop
  to   = yandex_vpc_subnet.develop["ru-central1-a"]
}

resource "yandex_vpc_subnet" "develop" {
  for_each = local.subnet_cidrs

  name           = each.key == var.default_zone ? var.vpc_name : "${var.vpc_name}-${each.key}"
  zone           = each.key
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [each.value]
}
