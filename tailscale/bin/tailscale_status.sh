TAILSCALE=/mnt/us/extensions/tailscale/bin/tailscale
LOG=/mnt/us/extensions/tailscale/bin/tailscale_status_log.txt

eips_log() {
    echo "$1" >> "$LOG"
    eips 0 22 "$(printf '%-50s' "$1")" 2>/dev/null
}

echo "[$(date)] Checking Tailscale status..." > "$LOG"

# https://github.com/barolinecrewer/tailscale_kual_extras/blob/85d040bd5e4038bb842163468a6eee785c11a9c7/koreader/tailscale.koplugin/main.lua#L79
BACKENDSTATE=$("$TAILSCALE" status --json 2>/dev/null |
    sed -n 's/.*"BackendState"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')

eips_log $BACKENDSTATE
