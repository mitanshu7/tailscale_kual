#!/bin/sh

TAILSCALE=/mnt/us/extensions/tailscale/bin/tailscale
LOG=/mnt/us/extensions/tailscale/bin/taildrop_receive_files_log.txt
TAILDROP_ARGS_FILE=/mnt/us/extensions/tailscale/bin/taildrop.args

# Arguments passed verbatim to `tailscale file get` from the taildrop.args file
# (put all flags on a single line, e.g. "/mnt/us/documents"; no comments).
if [ -f "$TAILDROP_ARGS_FILE" ]; then
    TAILDROP_ARGS=$(cat "$TAILDROP_ARGS_FILE")
else
    TAILDROP_ARGS="--conflict=rename /mnt/us/documents"
fi

eips_log() {
    echo "$1" >> "$LOG"
    eips 0 22 "$(printf '%-50s' "$1")" 2>/dev/null
}


echo "[$(date)] Starting Taildrop receive..." > "$LOG"
eips_log "Receiving files from Taildrop..."

if "$TAILSCALE" file get "$TAILDROP_ARGS" >> "$LOG" 2>&1; then
    eips_log "Files received!"
else
    eips_log "Failed to receive. Please check logs."
    exit 1
fi
