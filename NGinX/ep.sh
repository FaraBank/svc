#!/bin/sh
set -eu

mkdir -p /etc/letsencrypt /var/lib/letsencrypt /var/log/letsencrypt

if [ "${FAB_NGINX_SSL:-false}" = "true" ]; then
email="${CERTBOT_EMAIL:-admin@farabank.app}"
# The secret file is a certbot credentials file: dns_cloudflare_api_token = <token>
creds=/etc/cloudflare.token
propagation="${CERTBOT_DNS_PROPAGATION_SECONDS:-30}"

for domain in farabank.app; do
    certbot certonly \
        --non-interactive \
        --agree-tos \
        --no-eff-email \
        --email "$email" \
        --dns-cloudflare \
        --dns-cloudflare-credentials "$creds" \
        --dns-cloudflare-propagation-seconds "$propagation" \
        --keep-until-expiring \
        --cert-name "$domain" \
        -d "*.$domain" -d "$domain"
done

# Certbot recommends renewing twice a day. Reload nginx only when a cert changes.
nohup sh -c 'while true; do sleep 12h; certbot renew --quiet --deploy-hook "nginx -s reload" || echo "certbot renew failed" >&2; done' &
fi

# The TLS server blocks follow the runtime flag. A build-time copy cannot see
# the value prod compose sets, and appending on every start would duplicate them.
if [ "${FAB_NGINX_SSL:-false}" = "true" ]; then
    cp /etc/nginx/nginx.ssl.conf /etc/nginx/conf.d/ssl.conf
else
    rm -f /etc/nginx/conf.d/ssl.conf
fi

exec /docker-entrypoint.sh "$@"
