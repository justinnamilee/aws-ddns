#!/usr/bin/env bash

set -e

DEFAULTS=/etc/default
SBIN=/usr/local/sbin
SERVICES=/etc/systemd/system

NAME="aws-ddns"
SCRIPT="sbin/$NAME"
DEFINITION="service/$NAME@.service"
EXAMPLE="$NAME@example"
COUNT=0
SUDO=

error() { echo "ERROR: $@" >&2; exit 1; }
warn() { echo " WARN: $@" >&2; }
log() { echo " INFO: $@" >&2; }

if [ "$(id -u)" -ne 0 ]; then
  warn "Not running as root..."

  if command -v sudo &>/dev/null; then
    SUDO=sudo
    log "Adding sudo to command calls."
  else
    log "Service can be manually setup with user-level systemd."
    warn "Will try to proceed anyway..."
  fi
fi

[ -f "$(dirname $0)/../$SCRIPT" ] ||
  error "Missing '$SCRIPT' file..."

[ -f "$(dirname $0)/../$DEFINITION" ] ||
  error "Missing '$DEFINITION' file..."

[ -d "$DEFAULTS" ] ||
  error "Missing '$DEFAULTS' folder..."

[ -d "$SBIN" ] ||
  error "Missing '$SBIN' folder..."

[ -d "$SERVICES" ] ||
  error "Missing '$SERVICES' folder..."

# install service and definition
$SUDO install -v -t "$SBIN" "$SCRIPT"
$SUDO install -v -m 0644 -t "$SERVICES" "$DEFINITION"

# install configs
for f in $(ls -1v "$(dirname $0)/../$NAME@"* | grep -v "$EXAMPLE"); do
  $SUDO install -v -m 0644 -t "$DEFAULTS" "$f"
  ((COUNT+=1))
done

log "Finished installing configs: $COUNT"
log "$SUDO" "systemctl daemon-reload, to refresh systemd."
log "$SUDO" "systemctl enable --now aws-ddns@<config>, to start."

exit 0
