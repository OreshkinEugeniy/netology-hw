resource "yandex_vpc_subnet" "subnet-10" {
  name           = "subnet-10"
  zone           = var.project_config["zone"]
  v4_cidr_blocks = ["192.168.10.0/24"]
  network_id     = var.project_config["network_id"]
  #route_table_id = yandex_vpc_route_table.bastion_egress.id
}

resource "yandex_vpc_address" "vm-manager-1-public-ip" {
  name = "vm-manager-1-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone"]
  }
}
/*

resource "yandex_vpc_address" "vm-manager-2-public-ip" {
  name = "vm-manager-2-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone"]
  }
}

resource "yandex_vpc_address" "vm-manager-3-public-ip" {
  name = "vm-manager-3-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone"]
  }
}

resource "yandex_vpc_address" "vm-worker-1-public-ip" {
  name = "vm-worker-1-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone"]
  }
}

resource "yandex_vpc_address" "vm-worker-2-public-ip" {
  name = "vm-worker-2-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone"]
  }
}

resource "yandex_vpc_address" "vm-worker-3-public-ip" {
  name = "vm-worker-3-public-ip"

  external_ipv4_address {
    zone_id = var.project_config["zone"]
  }
}
*/