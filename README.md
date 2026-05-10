# simplepgbackup

Simple Postgres backup/restore docker image.

Just a docker wrapper around `pgdump | gzip | rclone rcat` with pinned tools.

**If you don't know what that means, this isn't for you.**

## Usage

Set the following env vars when you run this docker file:

```sh
# back up foo, bar and baz
DATABASES=foo bar baz
# rclone format for where to write to
BACKUP_DEST=b2:mybucket

# then set RCLONE and POSTGRES env vars as you wish e.g.
RCLONE_CONFIG_B2_TYPE=b2
RCLONE_CONFIG_B2_ACCOUNT=accountid
RCLONE_CONFIG_B2_KEY=accountkey

PGUSER=user
PGPASSWORD=asdfasdfasdfasdf
```

## More practical usage in prod environments

Put something like this in your docker compose file - ofelia is a cron-like for docker.

```yaml
ofelia:
    image: mcuadros/ofelia@sha256:efcbe2c5cf658a25de6443c1462d653f9cc03791d642e01fc6c638a00f97e492
    container_name: ofelia
    restart: unless-stopped
    command: daemon --docker
    volumes:
        - /var/run/docker.sock:/var/run/docker.sock:ro
    labels:
        ofelia.enabled: "true"
        ofelia.job-run.pg-backup.schedule: "0 3 * * *"
        ofelia.job-run.pg-backup.image: "ghcr.io/zkldi/simplepgbackup:latest"
        ofelia.job-run.pg-backup.command: "/usr/local/bin/backup.sh"
        ofelia.job-run.pg-backup.network: "whatever"
        ofelia.job-run.pg-backup.delete: "true"
        ofelia.job-run.pg-backup.environment: '["DATABASES=${DATABASES}","BACKUP_DEST=b2:${BACKUP_BUCKET}","PGHOST=whatever-postgres","PGUSER=user","PGPASSWORD=${POSTGRES_PASSWORD}","RCLONE_CONFIG_B2_TYPE=b2","RCLONE_CONFIG_B2_ACCOUNT=${B2_BACKUP_KEY_ID}","RCLONE_CONFIG_B2_KEY=${B2_BACKUP_APPLICATION_KEY}"]'
```
