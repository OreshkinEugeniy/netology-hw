
# -------------- worker VMs disks ----------------
resource "yandex_compute_disk" "web-data-vm-worker-1" {
  name     = "web-data-vm-worker-1"
  zone     = var.project_config["zone"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}


resource "yandex_compute_disk" "web-data-vm-worker-2" {
  name     = "web-data-vm-worker-2"
  zone     = var.project_config["zone"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}


resource "yandex_compute_disk" "web-data-vm-worker-3" {
  name     = "web-data-vm-worker-3"
  zone     = var.project_config["zone"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}


# ------------------ manager VMs disks -------------------

resource "yandex_compute_disk" "web-data-vm-manager-1" {
  name     = "web-data-vm-manager-1"
  zone     = var.project_config["zone"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}


resource "yandex_compute_disk" "web-data-vm-manager-2" {
  name     = "web-data-vm-manager-2"
  zone     = var.project_config["zone"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}

resource "yandex_compute_disk" "web-data-vm-manager-3" {
  name     = "web-data-vm-manager-3"
  zone     = var.project_config["zone"]
  type     = "network-hdd"
  size     = 20
  image_id = var.ubuntu_2404LTS_image

  lifecycle {
    prevent_destroy = true
  }
}