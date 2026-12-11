oc() {
  local profile=auto account dir memory
  case "${1:-}" in free|economy|code|cybersec|auto) profile="$1"; shift;; esac
  if [[ $profile == auto ]]; then
    profile=free
    if [[ ${OC_DISCOUNT_CONFIRMED:-0} == 1 ]]; then
      local dow hour
      dow=$(TZ=Europe/Rome date +%u)
      hour=$(TZ=Europe/Rome date +%H)
      hour=$((10#$hour))
      if (( dow >= 6 || hour >= 11 || hour < 2 || (hour >= 5 && hour < 7) )); then profile=economy; fi
    fi
  fi
  dir="$HOME/.config/opencode"
  [[ -f "$dir/opencode.json" ]] || { print -u2 'Profile missing'; return 1; }
  account=openrouter-deepseek
  [[ $profile == free ]] && account=openrouter-free
  [[ -x /usr/local/opt/node/bin/node && -f /Users/michele/.codex/harness/runtime/npm/node_modules/context-mode/server.mjs ]] || { print -u2 'Context Mode executable or server missing'; return 1; }
  memory=engineering
  [[ $profile == free ]] && memory=free
  [[ $profile == cybersec ]] && memory=cybersec
  local title=openai/gpt-6-luna
  [[ $profile == free ]] && title=openrouter/nvidia/nemotron-3.5-lightning:free
  # Native credentials are shared. Do not run different accounts concurrently.
  command opencode auth switch openrouter "$account" || return 1
  print -u2 "OpenCode profile: $profile ($account)"
    MEMPALACE_CONFIG_DIR="$HOME/.local/share/mempalace/$memory" OC_TITLE_MODEL="$title" \
    OPENCODE_ENABLE_EXA=1 OPENCODE_CONFIG_DIR="$dir" OPENCODE_CONFIG="$dir/opencode.json" \
    OPENCODE_DISABLE_PROJECT_CONFIG=1 OH_MY_OPENCODE_SLIM_PRESET="$profile" \
    command opencode --standalone "$@"
}
alias oc-free='oc free'
alias oc-eco='oc economy'
alias oc-code='oc code'
alias oc-sec='oc cybersec'
