# Linkding — self-hosted bookmark manager (https://github.com/sissbruecker/linkding)
# Pinned to an exact upstream release. The alpine variant is ~51 MB and runs
# the same code as the default image; SQLite is the built-in database.
FROM sissbruecker/linkding:1.47.0-alpine

# Non-secret settings. The superuser is created on first start by the image's
# own bootstrap.sh (manage.py create_initial_superuser) and is a no-op if the
# user already exists.
ENV LD_SUPERUSER_NAME=admin
# Coolify terminates TLS in front of the container, so Django must trust the
# public origin for POST requests (login, saving bookmarks) or it fails CSRF checks.
ENV LD_CSRF_TRUSTED_ORIGINS="https://linkding.poc.ardotconsulting.com"
# Keep background tasks (favicon fetching, snapshots) on so saved bookmarks look complete.
ENV LD_DISABLE_BACKGROUND_TASKS=False

# The generated secret is exposed to this container as ADMIN_PASSWORD (the name
# set in ardotconsulting/pocs), but linkding reads LD_SUPERUSER_PASSWORD. Map it
# at runtime here; it isn't known at build time so an ENV line can't do this.
COPY --chmod=755 entrypoint.sh /entrypoint.sh

EXPOSE 9090

ENTRYPOINT ["/entrypoint.sh"]
