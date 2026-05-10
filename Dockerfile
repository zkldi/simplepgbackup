FROM debian:bookworm-slim
ARG PG_VERSION
RUN apt-get update -qq \
	&& apt-get install -y --no-install-recommends gnupg curl ca-certificates \
	&& curl -fsSL https://www.postgresql.org/media/keys/ACCC4CF8.asc \
	   | gpg --dearmor -o /usr/share/keyrings/pgdg.gpg \
	&& echo "deb [signed-by=/usr/share/keyrings/pgdg.gpg] https://apt.postgresql.org/pub/repos/apt bookworm-pgdg main" \
	   > /etc/apt/sources.list.d/pgdg.list \
	&& apt-get update -qq \
	&& apt-get install -y --no-install-recommends postgresql-client-${PG_VERSION} rclone \
	&& rm -rf /var/lib/apt/lists/*
COPY src/backup.sh /usr/local/bin/backup.sh
COPY src/list-backups.sh /usr/local/bin/list-backups.sh
COPY src/restore-stream.sh /usr/local/bin/restore-stream.sh
RUN chmod +x /usr/local/bin/backup.sh /usr/local/bin/list-backups.sh /usr/local/bin/restore-stream.sh
CMD ["/usr/local/bin/backup.sh"]
