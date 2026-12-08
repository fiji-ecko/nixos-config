set -euo pipefail

# Watches the battery and sends two dunst notifications:
#   40% - below normal
#   20% - very low (critical, stays until dismissed)
#
# Each threshold is announced once per discharge cycle; the state is reset
# when the charger is connected.
#
# Optional overrides for manual testing:
#   BATTERY_PATH=/sys/class/power_supply/BAT0
#   BATTERY_NOTIFY_STATE=/tmp/battery-state
#   BATTERY_NOTIFY_DRY_RUN=1

battery="${BATTERY_PATH:-}"
if [ -z "$battery" ]; then
  for candidate in /sys/class/power_supply/BAT*; do
    if [ -r "$candidate/capacity" ] && [ -r "$candidate/status" ]; then
      battery="$candidate"
      break
    fi
  done
fi

if [ -z "$battery" ]; then
  exit 0
fi

state_file="${BATTERY_NOTIFY_STATE:-${XDG_RUNTIME_DIR:-/tmp}/battery-notify.state}"

ac_online() {
  for ac in /sys/class/power_supply/AC* /sys/class/power_supply/DP*; do
    if [ -r "$ac/online" ] && [ "$(cat "$ac/online")" = "1" ]; then
      return 0
    fi
  done
  return 1
}

send() {
  local urgency="$1" level="$2" summary="$3" body="$4" icon="$5" timeout="$6"

  if [ "${BATTERY_NOTIFY_DRY_RUN:-0}" = "1" ]; then
    printf '[%s] %s | %s | %s\n' "$urgency" "$summary" "$body" "$icon"
    return 0
  fi

  notify-send \
    --app-name="Battery" \
    --urgency="$urgency" \
    --icon="$icon" \
    --expire-time="$timeout" \
    --hint="string:x-dunst-stack-tag:battery" \
    --hint="int:value:$level" \
    "$summary" "$body"
}

check() {
  local capacity status desired last=0

  capacity=$(cat "$battery/capacity")
  status=$(cat "$battery/status")

  if [ -r "$state_file" ]; then
    last=$(cat "$state_file" 2>/dev/null || printf '0')
  fi

  # Charger connected: arm both thresholds again.
  if ac_online || [ "$status" = "Charging" ] || [ "$status" = "Full" ]; then
    printf '0\n' > "$state_file"
    return 0
  fi

  desired=0
  if [ "$capacity" -le 20 ]; then
    desired=20
  elif [ "$capacity" -le 40 ]; then
    desired=40
  fi

  if [ "$desired" -ne 0 ] && [ "$desired" -ne "$last" ]; then
    if [ "$desired" -eq 20 ]; then
      if send critical "$capacity" \
        "Battery very low" \
        "Only ${capacity}% left. Plug in the charger now." \
        "battery-empty" 0; then
        printf '20\n' > "$state_file"
      fi
    else
      if send normal "$capacity" \
        "Battery below normal" \
        "Battery is at ${capacity}%. A charger would be a good idea soon." \
        "battery-low" 10000; then
        printf '40\n' > "$state_file"
      fi
    fi
  elif [ "$desired" -eq 0 ]; then
    printf '0\n' > "$state_file"
  fi
}

if [ "${1:-}" = "--check" ]; then
  check
  exit 0
fi

# Give the session a moment to bring up the notification daemon.
sleep 15

while true; do
  check
  sleep 60
done
