#!/usr/bin/env bash
# Toggle Superwhisper dictation language between English and Portuguese.
# Bound to a tap of Left Alt in ~/.config/hypr/bindings.lua.
set -euo pipefail

current=$(superwhisper general show | jq -r '.config.language')

if [[ $current == pt* ]]; then
  next=en label="English"
else
  next=pt label="Português (BR)"
fi

superwhisper general set language "\"$next\"" >/dev/null
notify-send -t 1500 -a Superwhisper "Superwhisper" "Dictation language: $label"
