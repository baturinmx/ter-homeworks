resource "yandex_compute_disk" "storage" {
  count = var.storage_disk_count

  name = "storage-disk-${count.index + 1}"
  type = var.vm_boot_disk_type
  zone = var.storage_vm_zone
  size = var.storage_disk_size
}

resource "yandex_compute_instance" "storage" {
  name                      = "storage"
  platform_id               = var.vm_platform_id
  zone                      = var.storage_vm_zone
  allow_stopping_for_update = true

  resources {
    cores         = var.storage_vm_profile.cpu
    memory        = var.storage_vm_profile.ram
    core_fraction = var.vm_core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = var.vm_boot_disk_type
      size     = var.storage_vm_profile.disk
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop[var.storage_vm_zone].id
    nat                = var.vm_assign_public_ip
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    ssh-keys = "${var.vm_ssh_user}:${local.ssh_public_key}"
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.storage

    content {
      disk_id     = secondary_disk.value.id
      device_name = "storage-disk-${secondary_disk.key + 1}"
    }
  }
}
