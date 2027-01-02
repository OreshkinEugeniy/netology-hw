
### Задание 0
<img width="821" height="54" alt="image" src="https://github.com/user-attachments/assets/bfa8c4de-cc63-424e-b064-42db8d98cfde" />


### Задание 1
FROM python:3.12-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN python -m venv /opt/venv \
    && /opt/venv/bin/pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim AS runtime
WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
COPY . .
ENV PATH="/opt/venv/bin:$PATH"

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "5000"]

### Задание 3
<img width="1369" height="736" alt="image" src="https://github.com/user-attachments/assets/13947644-75af-4498-ae41-39aa7d5a1193" />

### Задание 4
#!/bin/bash
cd /opt
if [[ ! -d "shvirtd-example-python" ]; then
  git pull https://github.com/netology-code/shvirtd-example-python.git
fi
cd shvirtd-example-python
docker compose up -d --build

<img width="434" height="267" alt="image" src="https://github.com/user-attachments/assets/5fdbb130-b3ae-49c8-87af-48bfe2106da3" />

https://github.com/OreshkinEugeniy/shvirtd-example-python

### Задание 5
backup.sh
```
#!/bin/bash

set -euo pipefail

source /opt/shvirtd-example-python/.env

BACKUP_DIR="/opt/backup"
NETWORK="shvirtd-example-python_backend"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

umask 077
mkdir -p "$BACKUP_DIR"

TEMP_FILE=$(mktemp "$BACKUP_DIR/.mysql_XXXXXX")

trap 'rm -f "$TEMP_FILE"' EXIT

printf '%s' "$MYSQL_PASSWORD" | docker run --rm -i \
  --network "$NETWORK" \
  --entrypoint /bin/sh \
  schnitzler/mysqldump \
  -ec '
    apk add --no-cache mariadb-connector-c >&2

    if [ ! -f /usr/lib/mariadb/plugin/caching_sha2_password.so ]; then
      apk fix --no-cache mariadb-connector-c >&2
    fi

    test -f /usr/lib/mariadb/plugin/caching_sha2_password.so

    export MYSQL_PWD="$(cat)"

    exec mysqldump \
      --single-transaction \
      --quick \
      -h mysql \
      -u "$1" \
      "$2"
  ' -- "$MYSQL_USER" "$MYSQL_DATABASE" > "$TEMP_FILE"

test -s "$TEMP_FILE"
mv "$TEMP_FILE" "$BACKUP_DIR/mysql_${DATE}.sql"

echo "Backup completed successfully"
```

crontab:
```
#minute hour    day     month   week    command
*       *       *       *       *       bash /opt/shvirtd-example-python/backup.sh
```

### Задание 6
Смотрим через dive где есть bin/terraform
создаем папку для terraform-image, куда выгрузим bin/terraform
Делаем docker save  - создает архив.
потом с помощью jq смотрим json файл со слоями
далее через цикл находим в каком слое bin/terraform
Вытаскиваем из слоя (хэша, который в виде архива) bin/terraform
проверяем file bin/terraform
и работу программы ./terraform --version

<img width="1329" height="836" alt="image" src="https://github.com/user-attachments/assets/077f0d61-1e14-4d68-baf1-5df5d404fb29" />

<img width="1433" height="600" alt="image" src="https://github.com/user-attachments/assets/c7cd9c61-b67b-4697-8485-498af7464028" />


# Скачивание образа
docker pull hashicorp/terraform:latest

# Исследование слоёв образа через Dive
dive hashicorp/terraform:latest

# Сохранение образа в TAR-архив
docker save -o terraform.tar hashicorp/terraform:latest

# Просмотр содержимого архива
tar -tf terraform.tar

# Распаковка образа
mkdir terraform-image
tar -xf terraform.tar -C terraform-image

cd terraform-image

# Установка jq
sudo apt install -y jq

# Просмотр манифеста образа
jq . manifest.json

# Получение списка слоёв
jq -r '.[0].Layers[]' manifest.json

# Поиск слоя, содержащего bin/terraform
for layer in $(jq -r '.[0].Layers[]' manifest.json); do
    echo "Проверяем слой: $layer"
    tar -tf "$layer" | grep -E '(^|/)bin/terraform$'
done

# Извлечение бинарного файла из найденного слоя
tar -xvf blobs/sha256/ХЕШ_СЛОЯ bin/terraform

# Копирование бинарного файла
cp bin/terraform ../terraform
cd ..

# Предоставление права на выполнение
chmod +x terraform

# Проверка типа и архитектуры файла
file terraform

# Проверка работоспособности Terraform
./terraform version
