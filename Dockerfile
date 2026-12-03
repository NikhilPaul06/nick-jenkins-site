FROM nginx:alpine

COPY index.html login.html /usr/share/nginx/html/

EXPOSE 80
