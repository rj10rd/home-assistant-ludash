FROM ghcr.io/theduffman85/linux-update-dashboard:2026.12.18

RUN apt-get update && apt-get install -y --no-install-recommends jq nginx \
    && rm -f /etc/nginx/sites-enabled/default \
    && rm -rf /var/lib/apt/lists/*

COPY rootfs/ /
RUN chmod +x /usr/local/bin/ha-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/ha-entrypoint.sh"]
CMD ["node", "dist/server/index.js"]
