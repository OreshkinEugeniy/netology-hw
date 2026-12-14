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



Удаление рабочего контейнера
docker rm -f custom-nginx-t2 custom-nginx-t2
