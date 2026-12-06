#!/bin/sh
set -eu

OCC="php /var/www/html/occ"

INSTALL_APPS="
calendar
tasks
appointments
collectives
contacts
registration
groupfolders
deck
spreed
forms
announcementcenter
notes
analytics
money
cospend
external
secrets
terms_of_service
user_oidc
"

DISABLE_APPS="
firstrunwizard
nextcloud_announcements
survey_client
support
weather_status
recommendations
"

for app in $DISABLE_APPS; do
  $OCC app:disable "$app" 2>/dev/null || true
done

for app in $INSTALL_APPS; do
  $OCC app:install "$app" 2>/dev/null || $OCC app:enable "$app" 2>/dev/null || true
done
