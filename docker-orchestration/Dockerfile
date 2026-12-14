FROM nginx:1.29.0
COPY index.html /usr/share/nginx/html/index.html
CMD ["sh", "-c", "nginx -t && exec nginx -g 'daemon off;'"]
EXPOSE 80

