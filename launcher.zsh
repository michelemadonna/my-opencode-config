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
 local plan_model build_model title_model
local compaction_model summary_model

local model_free="openrouter/nvidia/nemotron-3.5-lightning:free"
local model_flash="openrouter/deepseek/deepseek-v4.1-flash-1017"
local model_pro="openrouter/deepseek/deepseek-v4-pro-0813"

local model_luna="openai/gpt-6-luna"
local model_terra="openai/gpt-6.1-terra"
local model_sol="openai/gpt-6.2-sol"

case "$profile" in
    free)
        plan_model="$model_free"
        build_model="$model_free"
        title_model="$model_free"
        compaction_model="$model_free"
        summary_model="$model_free"
        ;;

    economy)
        plan_model="$model_pro"
        build_model="$model_flash"
        title_model="$model_luna"
        compaction_model="$model_flash"
        summary_model="$model_flash"
        ;;

    code)
        plan_model="${model_terra}#high"
        build_model="${model_luna}#high"
        title_model="$model_luna"
        compaction_model="$model_luna"
        summary_model="$model_luna"
        ;;

    cybersec)
        plan_model="${model_sol}#high"
        build_model="${model_terra}#high"
        title_model="$model_luna"
        compaction_model="${model_terra}#medium"
        summary_model="$model_luna"
        ;;
esac
  # Native credentials are shared. Do not run different accounts concurrently.
  command opencode auth switch openrouter "$account" || return 1

  local -a oc_args

  case "${1:-}" in
      serve|web|service|auth|stats|models|plugin|session)
          oc_args=("$@")
          ;;
      run)
          shift
          oc_args=(run --standalone "$@")
          ;;
      *)
          oc_args=(--standalone "$@")
          ;;
  esac

  print -u2 "OpenCode profile: $profile ($account)"
  echo "Plan Model: $plan_model"
  echo "Build Model: $build_model"
  echo "Title Model: $title_model"
  echo "Compaction Model: $compaction_model"
  echo "Summary Model: $summary_model"

    DOTSH_AGENT=1 \
    MEMPALACE_CONFIG_DIR="$HOME/.local/share/mempalace/$memory" \
    OC_PLAN_MODEL="$plan_model" \
    OC_BUILD_MODEL="$build_model" \
    OC_TITLE_MODEL="$title_model" \
    OC_COMPACTION_MODEL="$compaction_model" \
    OC_SUMMARY_MODEL="$summary_model" \
    OPENCODE_ENABLE_EXA=1 \
    OPENCODE_CONFIG_DIR="$dir" \
    OPENCODE_CONFIG="$dir/opencode.json" \
    OPENCODE_DISABLE_PROJECT_CONFIG=1 \
    OH_MY_OPENCODE_SLIM_PRESET="$profile" \
    OPENCODE_PASSWORD='oc123' \
    command opencode "${oc_args[@]}"
}
alias oc-free='oc free'
alias oc-eco='oc economy'
alias oc-code='oc code'
alias oc-sec='oc cybersec'
