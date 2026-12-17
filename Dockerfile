# Nginx con version fija para que el build sea reproducible
FROM nginx:1.28-alpine

# Version que se muestra en la pagina. El pipeline pasa el SHA del commit
ARG APP_VERSION=local

# Se reemplaza el contenido por defecto de Nginx por el sitio
RUN rm -rf /usr/share/nginx/html/*
COPY src/ /usr/share/nginx/html/

# Deja la version escrita en el HTML para saber que commit esta desplegado
RUN sed -i "s/__APP_VERSION__/${APP_VERSION}/g" \
    /usr/share/nginx/html/index.html \
    /usr/share/nginx/html/verificacion.html

EXPOSE 80
