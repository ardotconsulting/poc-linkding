#!/usr/bin/env bash
# Maps the Coolify-provided ADMIN_PASSWORD onto the variable linkding reads,
# then hands off to the image's stock bootstrap (migrations, superuser, uwsgi).
set -e

if [ -n "${ADMIN_PASSWORD:-}" ] && [ -z "${LD_SUPERUSER_PASSWORD:-}" ]; then
  export LD_SUPERUSER_PASSWORD="${ADMIN_PASSWORD}"
fi

exec /etc/linkding/bootstrap.sh
