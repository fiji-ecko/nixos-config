#!/usr/bin/env bash
set -euo pipefail

battery=
for path in /sys/class/power_supply/BAT*; do
  if [[ -r $path/capacity ]]; then
    battery=$path
    break
  fi
done
[[ -n $battery ]] || exit 0

state="${XDG_RUNTIME_DIR:-/tmp}/battery-notify.state"

check() {
  local capacity status last=0 charging=0 ac
  read -r capacity < "$battery/capacity"
  read -r status < "$battery/status"
  if [[ -r $state ]]; then read -r last < "$state"; fi

  for ac in /sys/class/power_supply/AC*/online /sys/class/power_supply/DP*/online; do
    if [[ -r $ac ]] && [[ $(<"$ac") == 1 ]]; then charging=1; fi
  done
  if [[ $status == Charging || $status == Full ]]; then charging=1; fi

  if (( charging )); then
    last=0
  elif (( capacity <= 20 )) && (( last != 20 )); then
    notify-send --app-name=Battery --urgency=critical --icon=battery-empty \
      --hint=string:x-dunst-stack-tag:battery \
      "Battery very low" "Only ${capacity}% left. Plug in the charger now."
    last=20
  elif (( capacity <= 40 )) && (( last == 0 )); then
    notify-send --app-name=Battery --urgency=normal --icon=battery-low \
      --hint=string:x-dunst-stack-tag:battery \
      "Battery below normal" "Battery is at ${capacity}%. A charger would be a good idea soon."
    last=40
  elif (( capacity > 40 )); then
    last=0
  fi
  printf '%s\n' "$last" > "$state"
}

sleep 15
while true; do
  check
  sleep 60
done
