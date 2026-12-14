### Задание 1
https://hub.docker.com/repository/docker/opexenterprisedocker/custom_nginx/general
### Задание 2
root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# date +"%d-%m-%Y %T.%N %Z" ; sleep 0.150 ; docker ps ; ss -tlpn | grep 127.0.0.1:8080  ; docker logs custom-nginx-t2 -n1 ; docker exec -it custom-nginx-t2 base64 /usr/share/nginx/html/index.html
14-12-2026 07:36:29.610888404 UTC
CONTAINER ID   IMAGE                                     COMMAND                  CREATED              STATUS              PORTS                                     NAMES
d201eb7f9553   opexenterprisedocker/custom_nginx:1.0.0   "/docker-entrypoint.\u2026"   About a minute ago   Up About a minute   0.0.0.0:8080->80/tcp, [::]:8080->80/tcp   custom-nginx-t2
2026/12/14 07:34:32 [notice] 1#1: start worker process 11
PGh0bWw+CjxoZWFkPgpIZXksIE5ldG9sb2d5CjwvaGVhZD4KPGJvZHk+CjxoMT5JIHdpbGwgYmUg
RGV2T3BzIEVuZ2luZWVyITwvaDE+CjwvYm9keT4KPC9odG1sPgo=
root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# curl http://127.0.0.1:8080
<html>
<head>
Hey, Netology
</head>
<body>
<h1>I will be DevOps Engineer!</h1>
</body>
</html>

### Задание 3
Воспользуйтесь docker help или google, чтобы узнать как подключиться к стандартному потоку ввода/вывода/ошибок контейнера "custom-nginx-t2".
Подключитесь к контейнеру и нажмите комбинацию Ctrl-C.
Выполните docker ps -a и объясните своими словами почему контейнер остановился.
Перезапустите контейнер
Зайдите в интерактивный терминал контейнера "custom-nginx-t2" с оболочкой bash.
Установите любимый текстовый редактор(vim, nano итд) с помощью apt-get.
Отредактируйте файл "/etc/nginx/conf.d/default.conf", заменив порт "listen 80" на "listen 81".
Запомните(!) и выполните команду nginx -s reload, а затем внутри контейнера curl http://127.0.0.1:80 ; curl http://127.0.0.1:81.
Выйдите из контейнера, набрав в консоли exit или Ctrl-D.
Проверьте вывод команд: ss -tlpn | grep 127.0.0.1:8080 , docker port custom-nginx-t2, curl http://127.0.0.1:8080. Кратко объясните суть возникшей проблемы.
Это дополнительное, необязательное задание. Попробуйте самостоятельно исправить конфигурацию контейнера, используя доступные источники в интернете. Не изменяйте конфигурацию nginx и не удаляйте контейнер. Останавливать контейнер можно. пример источника
Удалите запущенный контейнер "custom-nginx-t2", не останавливая его.(воспользуйтесь --help или google)
В качестве ответа приложите скриншоты консоли, где видно все введенные команды и их вывод.


При смене порта nginx внутри контейнера на 81, пропал доступ снаружи по порту 8080 так как проброс был именно на 80 порт, а так как nginx теперь на 81 порту тог пересылка с 8080 на 80 не работает


смена порта для контейнера
1) Останавливаем контейнер
2) Делаем docker commit - сохраняем состояние контейнеа, настройки внутри, как новый локальный образ.
3) удаляем контейнер.
4) поднимаем контейнер с данными указанными в docker commit

root@ubuntu:/home/oreshkinem/netology-hw# docker commit custom-nginx-t2 opexenterprisedocker/custom_nginx:1.0.0
sha256:cb2d4....
root@ubuntu:/home/oreshkinem/netology-hw# docker rm custom-nginx-t2
custom-nginx-t2

root@ubuntu:/home/oreshkinem/netology-hw# docker run -p 8080:81 --name custom-nginx-t2 -d opexenterprisedocker/custom_nginx:1.0.0
a0da34...
root@ubuntu:/home/oreshkinem/netology-hw# curl http://127.0.0.1:8080
<html>
<head>
Hey, Netology
</head>
<body>
<h1>I will be DevOps Engineer!</h1>
</body>
</html>

<img width="741" height="269" alt="image" src="https://github.com/user-attachments/assets/6f737e7b-fca4-4f3d-949e-4576d6e81c77" />


Удаление рабочего контейнера
docker rm -f custom-nginx-t2 custom-nginx-t2

### Задание 4
Вместо образов debian и centos использовал свой nginx из за проблем с первым PID

root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# docker run -d --name debian -v $(pwd):/data nginx:1.0.0
df2c81cdc72413b8571c3b63490ab8a81eb0deeeac576b9629ac86820a2a25d7
root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# docker run -d --name centos -v $(pwd):/data nginx:1.0.0
a2ed1cb66b5ea50c1a6567351d6b04dce8d8fb009b4012aebaf028d80c2c1713
root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# docker ps
CONTAINER ID   IMAGE         COMMAND                  CREATED         STATUS         PORTS     NAMES
a2ed1cb66b5e   nginx:1.0.0   "/docker-entrypoint.\u2026"   3 seconds ago   Up 2 seconds   80/tcp    centos
df2c81cdc724   nginx:1.0.0   "/docker-entrypoint.\u2026"   8 seconds ago   Up 8 seconds   80/tcp    debian
root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# docker exec -it centos bash
root@a2ed1cb66b5e:/# echo "hello netology" > /data/hy.txt
root@a2ed1cb66b5e:/# exit
exit
root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# ls
Dockerfile  hy.txt  index.html  README.md
root@ubuntu:/home/oreshkinem/netology-hw/docker-orchestration# docker exec -it debian bash
root@df2c81cdc724:/# ls /data
Dockerfile  README.md  hy.txt  index.html

<img width="734" height="540" alt="image" src="https://github.com/user-attachments/assets/df6c6f91-66b5-48ae-b01f-35814fbaf46f" />

<img width="720" height="193" alt="image" src="https://github.com/user-attachments/assets/e64b549d-e36d-4f6e-bd1d-cc4b864cf547" />

### Задание 5
<img width="563" height="528" alt="image" src="https://github.com/user-attachments/assets/e7e0c236-f7f8-4f94-909c-66e135a800a8" />

<img width="644" height="563" alt="image" src="https://github.com/user-attachments/assets/159f14b7-f7c9-4850-a830-b9a3dac9d7ad" />

<img width="593" height="224" alt="image" src="https://github.com/user-attachments/assets/b6357c6f-fb1a-45c9-9fc4-58fee763d7b3" />

Убрал compose.yaml
<img width="734" height="395" alt="image" src="https://github.com/user-attachments/assets/c926acec-a634-4541-b7c9-de1acc3d529f" />

Первое предупреждение: что атирбут "Version" устаревший, он будет проигнорирован. Это просто legacy-директива, которая сейчас не используется

Второе предупреждение: Что есть один "осиротевший" сервис - docker-orchestration-portainer-1
Просит запускать docker compose с флагом --remove-orphans при удалении или изменении имени сервиса. Сервис стал "осиротевшим", так как я убрал compose-файл, а контейнер все еще висит, без файла конфигурации в директории
<img width="730" height="187" alt="image" src="https://github.com/user-attachments/assets/d880ca34-a511-4065-b935-c35fb488443e" />
