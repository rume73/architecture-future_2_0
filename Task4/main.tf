terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.140.0"
    }
  }
}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

resource "yandex_vpc_network" "future2_net" {
  name = "future2-network"
}

resource "yandex_vpc_subnet" "future2_subnet" {
  name           = "future2-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.future2_net.id
  v4_cidr_blocks = [var.subnet_cidr]
}

resource "yandex_compute_disk" "boot_disk" {
  name = "future2-boot-disk"
  type = "network-ssd"
  zone = var.zone
  size = var.disk_size
  image_id = "fd8vmcue7aajpmeo39kk" # Ubuntu 22.04 LTS
}

resource "yandex_compute_instance" "future2_vm" {
  name        = var.vm_name
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = var.vm_cores
    memory = var.vm_memory
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot_disk.id
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.future2_subnet.id
    nat       = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }
}