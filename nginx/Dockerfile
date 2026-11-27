FROM nginx:alpine
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
RUN apk add --no-cache openssl
COPY --chmod=755 cert.sh /docker-entrypoint.d/40-cert.sh
