packer {
  required_plugins {
    yandex = {
      version = ">= 1.1.2"
      source  = "github.com/hashicorp/yandex"
    }
  }
}

source "yandex" "debian_docker" {
  disk_type           = "network-hdd"
  folder_id           = "b1glmbfgcumg3v64kb9v"
  image_description   = "my custom debian with docker"
  image_name          = "debian-12-docker"
  source_image_family = "debian-12"
  ssh_username        = "debian"
  subnet_id           = "e9bl6t1g837rn5ulpbce"
  use_ipv4_nat        = true
  zone                = "ru-central1-a"
  token               = ""
}

build {
  sources = ["source.yandex.debian_docker"]

  provisioner "shell" {

    inline = [
      <<-EOF
        set -eu

        # Обновление списка пакетов
        sudo apt-get update

        # Удаление конфликтующих пакетов
        for pkg in docker.io docker-compose docker-doc docker-buildx podman-docker containerd runc; do
          if dpkg-query -W -f='$${Status}' "$pkg" 2>/dev/null | grep -q "install ok installed"; then
            sudo apt-get remove -y "$pkg"
          fi
        done

        # Установка зависимостей
        sudo apt-get install -y ca-certificates curl

        # Добавление официального GPG-ключа Docker
        sudo install -m 0755 -d /etc/apt/keyrings

        sudo curl -fsSL https://download.docker.com/linux/debian/gpg \
          -o /etc/apt/keyrings/docker.asc

        sudo chmod a+r /etc/apt/keyrings/docker.asc

        # Добавление репозитория Docker
        sudo tee /etc/apt/sources.list.d/docker.sources > /dev/null <<DOCKER
        Types: deb
        URIs: https://download.docker.com/linux/debian
        Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
        Components: stable
        Architectures: $(dpkg --print-architecture)
        Signed-By: /etc/apt/keyrings/docker.asc
        DOCKER

        # Обновление списка пакетов после добавления репозитория
        sudo apt-get update

        # Установка Docker
        sudo apt-get install -y \
          docker-ce \
          docker-ce-cli \
          containerd.io \
          docker-buildx-plugin \
          docker-compose-plugin

        # Запуск Docker и добавление в автозагрузку
        sudo systemctl enable --now docker

        # Установка дополнительных утилит
        sudo apt-get install -y htop tmux

        # Проверка установки
        sudo docker --version
        sudo docker compose version
        sudo systemctl is-active docker

        # Очистка кеша пакетов
        sudo apt-get clean
      EOF
    ]
  }
}
