ARG CB_VER
ARG NX_VER
FROM certbot/dns-cloudflare:v${CB_VER} AS certbot

FROM nginx:${NX_VER}

# Certbot and the Cloudflare DNS plugin, copied from the official image.
COPY --from=certbot /usr/local /usr/local
COPY --from=certbot /opt/certbot /opt/certbot

RUN apk add --no-cache openssl ca-certificates

ARG FAB_NGINX_SSL=false
ENV FAB_NGINX_SSL=${FAB_NGINX_SSL}

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY nginx.ssl.conf /etc/nginx/nginx.ssl.conf
COPY ep.sh /entrypoint.sh
RUN sed -i 's/\r$//' /entrypoint.sh \
	&& chmod 755 /entrypoint.sh

VOLUME ["/etc/letsencrypt", "/var/lib/letsencrypt"]
EXPOSE 443

ENTRYPOINT ["/entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]
