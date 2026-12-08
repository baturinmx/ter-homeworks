module "vpc_dev" {
  source         = "./vpc"
  env_name       = var.vpc_name
  zone           = var.default_zone
  v4_cidr_blocks = var.default_cidr
}

data "template_file" "cloudinit" {
  template = file("${path.module}/cloud-init.yml")

  vars = {
    ssh_public_key = var.ssh_public_key
  }
}

module "marketing_vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main"
  env_name       = var.vpc_name
  network_id     = module.vpc_dev.network_id
  subnet_zones   = [module.vpc_dev.subnet.zone]
  subnet_ids     = [module.vpc_dev.subnet.id]
  instance_name  = var.vm_web_name
  instance_count = 1
  image_family   = "ubuntu-2004-lts"
  public_ip      = true

  labels = {
    project = "marketing"
  }

  metadata = {
    user-data          = data.template_file.cloudinit.rendered
    serial-port-enable = 1
  }
}

module "analytics_vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main"
  env_name       = var.vpc_name
  network_id     = module.vpc_dev.network_id
  subnet_zones   = [module.vpc_dev.subnet.zone]
  subnet_ids     = [module.vpc_dev.subnet.id]
  instance_name  = var.vm_db_name
  instance_count = 1
  image_family   = "ubuntu-2004-lts"
  public_ip      = true

  labels = {
    project = "analytics"
  }

  metadata = {
    user-data          = data.template_file.cloudinit.rendered
    serial-port-enable = 1
  }
}

# Preserve the existing resources when moving them into the local module.
moved {
  from = yandex_vpc_network.develop
  to   = module.vpc_dev.yandex_vpc_network.network
}

moved {
  from = yandex_vpc_subnet.develop
  to   = module.vpc_dev.yandex_vpc_subnet.subnet
}
