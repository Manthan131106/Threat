#!/bin/sh
# Nightly backup, run by cron at 02:00  (snapshot 2026-11-30, fictional)
DATE=$(date +%F)
pg_dump "postgres://portal:portal123@127.0.0.1:5432/portal" > /tmp/portal-$DATE.sql
s3cmd put --acl-public /tmp/portal-$DATE.sql s3://vidyanta-backups/
# Old backups are kept for ever. A restore has never been tested.
