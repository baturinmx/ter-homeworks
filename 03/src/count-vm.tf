resource "yandex_compute_instance" "web" {
  count = var.web_vm_count

  name        = "${var.web_vm_prefix}-${count.index + 1}"
  platform_id = var.vm_platform_id
  zone        = local.web_vm_zones[count.index]

  resources {
    cores         = var.web_vm_profile.cpu
    memory        = var.web_vm_profile.ram
    core_fraction = var.vm_core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = var.vm_boot_disk_type
      size     = var.web_vm_profile.disk
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop[local.web_vm_zones[count.index]].id
    nat                = var.vm_assign_public_ip
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    ssh-keys = "${var.vm_ssh_user}:${local.ssh_public_key}"
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }

  depends_on = [yandex_compute_instance.database]
}
