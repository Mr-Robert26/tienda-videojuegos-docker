# Servidor web nginx: entrega la página de la tienda y hace de
# reverse proxy hacia la API (ver nginx.conf)
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
