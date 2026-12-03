# Helper image for ha-nightly-backup.sh: sqlite3 + busybox (tar/sha256sum) on a pinned base.
# Local-only image (claryel/ha-backup:1) - rebuild with: docker build -t claryel/ha-backup:1 .
FROM alpine:3.22
RUN apk add --no-cache sqlite
