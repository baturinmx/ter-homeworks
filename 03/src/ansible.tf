resource "local_file" "ansible_inventory" {
  filename        = "${path.module}/hosts.ini"
  file_permission = "0644"

  content = templatefile("${path.module}/hosts.tftpl", {
    webservers = yandex_compute_instance.web
    databases  = yandex_compute_instance.database
    storage    = yandex_compute_instance.storage
  })
}
