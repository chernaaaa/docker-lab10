#!/bin/sh
set -eu

# Ключ и самоподписанный сертификат создаются внутри контейнера.
cd /etc/nginx
openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
    -subj '/CN=localhost' -addext 'subjectAltName=DNS:localhost' \
    -keyout localhost.key -out localhost.crt
