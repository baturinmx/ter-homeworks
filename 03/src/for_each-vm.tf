data "yandex_compute_image" "ubuntu" {
  family = var.vm_image_family
}

locals {
  ssh_public_key = file(pathexpand("~/.ssh/id_rsa.pub"))
}

resource "yandex_compute_instance" "database" {
  for_each = {
    for vm in var.each_vm : vm.vm_name => vm
  }

  name        = each.value.vm_name
  platform_id = var.vm_platform_id
  zone        = var.database_vm_zones[each.key]

  resources {
    cores         = each.value.cpu
    memory        = each.value.ram
    core_fraction = var.vm_core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = var.database_vm_disk_types[each.key]
      size     = each.value.disk_volume
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop[var.database_vm_zones[each.key]].id
    nat                = var.vm_assign_public_ip
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    ssh-keys = "${var.vm_ssh_user}:${local.ssh_public_key}"
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }
}
