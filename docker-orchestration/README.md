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
