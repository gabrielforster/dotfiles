#!/usr/bin/env bash
# Toggle Superwhisper dictation language between English and Portuguese.
# Bound to Super + Left Alt in ~/.config/hypr/bindings.lua.
set -euo pipefail

current=$(superwhisper general show | jq -r '.config.language')

# No notification: the dictation-language bar widget shows the change.
if [[ $current == pt* ]]; then
  next=en
else
  next=pt
fi

superwhisper general set language "\"$next\"" >/dev/null
