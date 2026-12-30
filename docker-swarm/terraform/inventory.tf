resource "local_file" "ansible_inventory" {
  filename        = abspath("${path.module}/../ansible/inventory.ini")
  file_permission = "0644"

  content = <<-EOT
[workers]
vm-worker-1 ansible_host=${yandex_compute_instance.vm-worker-1.network_interface[0].nat_ip_address}
vm-worker-2 ansible_host=${yandex_compute_instance.vm-worker-2.network_interface[0].nat_ip_address}
vm-worker-3 ansible_host=${yandex_compute_instance.vm-worker-3.network_interface[0].nat_ip_address}

[managers]
vm-manager-1 ansible_host=${yandex_compute_instance.vm-manager-1.network_interface[0].nat_ip_address} subnet=${yandex_vpc_subnet.subnet-10.v4_cidr_blocks[0]}
vm-manager-2 ansible_host=${yandex_compute_instance.vm-manager-2.network_interface[0].nat_ip_address}
vm-manager-3 ansible_host=${yandex_compute_instance.vm-manager-3.network_interface[0].nat_ip_address}

[all:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/id_ed25519
ansible_python_interpreter=/usr/bin/python3
ansible_ssh_common_args='-o StrictHostKeyChecking=accept-new'
EOT
}