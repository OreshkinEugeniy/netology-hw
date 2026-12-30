variable "yc_token" {
  type    = string
  default = "$TF_VAR_yc_token"
}




variable "project_config" {
  type        = map(string)
  description = "Конфигурация проекта в Yandex Cloud"
}

variable "vm_data" {
  type        = map(string)
  description = "Данные для доступа к вм"
}

variable "ubuntu_2404LTS_image" {
  type    = string
  default = "fd8vrf89cb61idivs9os"
}
