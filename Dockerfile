FROM nginx:1.20.2
COPY app/index.html /usr/share/nginx/html/index.html
EXPOSE 80
