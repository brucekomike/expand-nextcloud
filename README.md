# expand-nextcloud

Custom Nextcloud images (`nextcloud:32.0.5` and `nextcloud:32.0.5-fpm`) with post-installation and post-upgrade hooks that:

1. Disable unnecessary default apps (`firstrunwizard`, `nextcloud_announcements`, `survey_client`, `support`, `weather_status`, `recommendations`).
2. Install and enable:
   `calendar`, `tasks`, `appointments`, `collectives`, `contacts`, `registration`, `groupfolders`, `deck`, `spreed` (Talk), `forms`, `announcementcenter`, `notes`, `analytics`, `money`, `cospend`, `external`, `secrets`, `terms_of_service`, and `user_oidc`.

## Manual run on an existing container

```bash
docker exec -u www-data cloud /docker-entrypoint-hooks.d/post-installation/10-apps.sh
```
