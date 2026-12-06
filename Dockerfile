FROM nextcloud:32.0.5

COPY scripts/10-apps.sh /docker-entrypoint-hooks.d/post-installation/10-apps.sh
COPY scripts/10-apps.sh /docker-entrypoint-hooks.d/post-upgrade/10-apps.sh
RUN chmod +x /docker-entrypoint-hooks.d/post-installation/10-apps.sh \
    /docker-entrypoint-hooks.d/post-upgrade/10-apps.sh
