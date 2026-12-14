#!/bin/zsh
# Daily safe backup of Auto-Tung / SolarPulse live data into OneDrive SI (or Google Drive SI).
# - Uses SQLite's online backup API (safe while Auto-Tung is running and writing).
# - Excludes secrets (pushover.env, app_access.json, tuya_local_keys.json) and venv/logs.
# - Stages in /tmp before copying into SI so cloud sync never sees partial files.
set -euo pipefail

DATA=${AUTOTUNG_DATA:-$HOME/.solarpulse-monitor}
WORK=$DATA/work
SI_ROOT=${AUTOTUNG_SI_ROOT:-$HOME/OneDrive/SI}
DEST="$SI_ROOT/Personal/Home Automation/backups"
KEEP_DAYS=${BACKUP_KEEP_DAYS:-14}
PY=${AUTOTUNG_PYTHON:-/usr/bin/python3}
[[ -x $DATA/work/solar-bridge-venv/bin/python ]] && PY=$DATA/work/solar-bridge-venv/bin/python

log() { print -r -- "$(TZ=Asia/Karachi date '+%Y-%m-%d %H:%M:%S') $*"; }

if [[ ! -d $WORK ]]; then
  log "ERROR: work directory missing at $WORK" >&2
  exit 1
fi
if [[ ! -d $SI_ROOT ]]; then
  log "ERROR: SI root missing at $SI_ROOT" >&2
  exit 1
fi

STAMP=$(TZ=Asia/Karachi date '+%Y-%m-%d')
STAGE=$(mktemp -d /tmp/solarpulse-backup.XXXXXX)
trap 'rm -rf "$STAGE"' EXIT

SNAP=$STAGE/latest
mkdir -p "$SNAP" "$DEST/archive"

# 1. Online backup of every *.sqlite3 database + quick_check verification
"$PY" - "$WORK" "$SNAP" <<'PY'
import pathlib, sqlite3, sys

work = pathlib.Path(sys.argv[1])
snap = pathlib.Path(sys.argv[2])

for db_path in sorted(work.glob("*.sqlite3")):
    out_path = snap / db_path.name
    src = sqlite3.connect(f"file:{db_path}?mode=ro", uri=True, timeout=30.0)
    dst = sqlite3.connect(out_path, timeout=30.0)
    try:
        src.backup(dst)
        dst.commit()
        check = dst.execute("PRAGMA quick_check;").fetchone()
        if not check or check[0] != "ok":
            raise RuntimeError(f"{db_path.name} integrity check failed: {check}")
    finally:
        dst.close()
        src.close()
PY

# 2. Non-secret config, state, mode, and activity files
setopt NULL_GLOB
for f in "$WORK"/activity.jsonl "$WORK"/*_mode; do
  cp -p "$f" "$SNAP/"
done
for f in "$WORK"/*.json; do
  case "${f:t}" in
    app_access.json) continue ;; # secret LAN tokens & PIN hash
    *) cp -p "$f" "$SNAP/" ;;
  esac
done
unsetopt NULL_GLOB

# 3. Manifest with timestamps and sizes
{
  print -r -- "backup_at_pkt: $(TZ=Asia/Karachi date '+%Y-%m-%d %H:%M:%S %Z')"
  print -r -- "source: $WORK"
  ls -lh "$SNAP"
} > "$SNAP/MANIFEST.txt"

# 4. Compressed daily archive (written to staging first, then moved atomically)
ARCHIVE_NAME="solarpulse-backup-$STAMP.tar.gz"
tar -C "$STAGE" -czf "$STAGE/$ARCHIVE_NAME" latest
mv -f "$STAGE/$ARCHIVE_NAME" "$DEST/archive/$ARCHIVE_NAME"

# 5. Atomic swap of latest/ snapshot inside SI
rm -rf "$DEST/latest.tmp" "$DEST/latest.prev"
cp -R "$SNAP" "$DEST/latest.tmp"
[[ -d "$DEST/latest" ]] && mv "$DEST/latest" "$DEST/latest.prev"
mv "$DEST/latest.tmp" "$DEST/latest"
rm -rf "$DEST/latest.prev"

# 6. Prune archives older than KEEP_DAYS
find "$DEST/archive" -name 'solarpulse-backup-*.tar.gz' -type f -mtime +"$KEEP_DAYS" -delete

SIZE=$(du -sh "$DEST/archive/$ARCHIVE_NAME" | cut -f1)
log "Backup complete -> $DEST/latest and archive/$ARCHIVE_NAME ($SIZE)"
