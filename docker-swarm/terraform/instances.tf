
# -----------worker VMs -----------
resource "yandex_compute_instance" "vm-worker-1" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-worker-1"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-worker-1.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-10.id
    nat       = true
    #nat_ip_address = yandex_vpc_address.vm-worker-1-public-ip.external_ipv4_address[0].address
  }
}



resource "yandex_compute_instance" "vm-worker-2" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-worker-2"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-worker-2.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-10.id
    nat       = true
    #nat_ip_address = yandex_vpc_address.vm-worker-2-public-ip.external_ipv4_address[0].address
  }
}



resource "yandex_compute_instance" "vm-worker-3" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-worker-3"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-worker-3.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-10.id
    nat       = true
    #nat_ip_address = yandex_vpc_address.vm-worker-3-public-ip.external_ipv4_address[0].address
  }
}



# ----------- Manager VM ----------

resource "yandex_compute_instance" "vm-manager-1" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-manager-1"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-manager-1.id
    auto_delete = false
  }

  network_interface {
    subnet_id      = yandex_vpc_subnet.subnet-10.id
    nat            = true
    nat_ip_address = yandex_vpc_address.vm-manager-1-public-ip.external_ipv4_address[0].address
  }
}

resource "yandex_compute_instance" "vm-manager-2" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-manager-2"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-manager-2.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-10.id
    nat            = true
    #nat_ip_address = yandex_vpc_address.vm-manager-2-public-ip.external_ipv4_address[0].address
  }
}

resource "yandex_compute_instance" "vm-manager-3" {
  service_account_id        = var.project_config["service_account_id"]
  name                      = "vm-manager-3"
  allow_stopping_for_update = true
  platform_id               = "standard-v3"
  zone                      = var.project_config["zone"]


  scheduling_policy {
    preemptible = true
  }

  metadata = {
    user-data = file("${path.module}/cloud-config")
  }
  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    disk_id     = yandex_compute_disk.web-data-vm-manager-3.id
    auto_delete = false
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-10.id
    nat            = true
    #nat_ip_address = yandex_vpc_address.vm-manager-3-public-ip.external_ipv4_address[0].address
  }
}