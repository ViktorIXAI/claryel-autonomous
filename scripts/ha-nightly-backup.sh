#!/usr/bin/env bash
# [EN] Home Assistant nightly backup: consistent SQLite copies + config files tar, verified, 14 nightly copies kept.
#      Silent on success (cron delivers output); prints exactly one alert line on failure.
# [RU] Ночной резерв Home Assistant: согласные копии SQLite + архив конфигов, проверка целостности, хранится 14 копий.
#      Успех — тишина; при сбое печатается ровно одна строка алерта.
set -euo pipefail

CONFIG_ROOT="${CLARYEL_HOME_ASSISTANT_CONFIG_ROOT:-/srv/claryel/config/homeassistant}"
BACKUP_ROOT=/srv/claryel/backup/homeassistant
KEEP=14
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"

alert() { echo "HA BACKUP FAILED: $*"; }
trap 'alert "step failed (exit $?), see journalctl/docker logs; last backups in '"$BACKUP_ROOT"'" ERR' ERR

# [EN] Container runs as root, so the root-owned config dir is readable without sudo on the host.
docker run --rm --entrypoint "" \
  -v "$CONFIG_ROOT:/cfg:ro" \
  -v "$BACKUP_ROOT:/backup" \
  claryel/ha-backup:1 sh -c '
set -eu
D=/backup/nightly-'"$STAMP"'
mkdir -p "$D"
sqlite3 "file:/cfg/home-assistant_v2.db?mode=ro&immutable=1" ".backup $D/home-assistant_v2.db"
sqlite3 "file:/cfg/zigbee.db?mode=ro&immutable=1" ".backup $D/zigbee.db"
tar --exclude="*.db-wal" --exclude="*.db-shm" --exclude="home-assistant_v2.db" --exclude="zigbee.db" \
    -czf "$D/config-files.tar.gz" -C /cfg .
mkdir -p /tmp/v && cp "$D/home-assistant_v2.db" /tmp/v/c.db
echo "core integrity: $(sqlite3 /tmp/v/c.db "PRAGMA integrity_check;")" > "$D/integrity.txt"
echo "zigbee rows: $(sqlite3 "$D/zigbee.db" "select count(*) from sqlite_master;")" >> "$D/integrity.txt"
grep -q "^core integrity: ok$" "$D/integrity.txt" || { echo "core db integrity check did not return ok"; exit 1; }
sha256sum "$D"/* > "$D/MANIFEST.sha256"
'

# [EN] Retention: keep the newest $KEEP nightly sets.
docker run --rm -v "$BACKUP_ROOT:/backup" alpine:3.20 sh -c \
  'cd /backup && ls -1d nightly-* 2>/dev/null | sort | head -n -'"$KEEP"' | xargs -r rm -rf'

# [EN] Verify the set we just wrote before declaring success (mounted at the same path the manifest stores).
docker run --rm --entrypoint "" -v "$BACKUP_ROOT:/backup:ro" claryel/ha-backup:1 sh -c \
  'cd /backup/nightly-'"$STAMP"' && sha256sum -c MANIFEST.sha256 >/dev/null && test -s config-files.tar.gz'

# [EN] Success is silent for the scheduler (chat noise-free); evidence goes to a local log the next run trims.
log="${HOME:-$(getent passwd "$(id -u)" | cut -d: -f6)}/.hermes/logs/ha-backup.log"
mkdir -p "$(dirname "$log")"
printf '%s ok %s/nightly-%s\n' "$(date -u +%FT%TZ)" "$BACKUP_ROOT" "$STAMP" >> "$log"
tail -n 60 "$log" > "$log.tmp" && mv "$log.tmp" "$log"
