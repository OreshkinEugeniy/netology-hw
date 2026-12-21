### Задание 3
<img width="1369" height="736" alt="image" src="https://github.com/user-attachments/assets/13947644-75af-4498-ae41-39aa7d5a1193" />

### Задание 4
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
