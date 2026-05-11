#!/usr/bin/env bash

set -euo pipefail

echo -n "Refreshing environment variables from registry for Git Bash. Please wait..."

original_username="${USERNAME-}"
original_architecture="${PROCESSOR_ARCHITECTURE-}"

f5_is_bash_identifier() {
  [[ "$1" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]
}

f5_trim_cr() {
  printf '%s' "${1%$'\r'}"
}

f5_expand_path() {
  local raw_path="$1"
  local expanded_path
  expanded_path="$(cmd.exe //d //c "echo $raw_path" 2>/dev/null | tr -d '\r')"

  if [ -n "$expanded_path" ] && command -v cygpath >/dev/null 2>&1; then
    cygpath -p -u "$expanded_path"
  else
    printf '%s' "$raw_path"
  fi
}

f5_apply_registry_key() {
  local key_path="$1"
  local line
  local name
  local type
  local value

  while IFS= read -r line; do
    line="$(f5_trim_cr "$line")"

    if [[ "$line" =~ ^[[:space:]]*([^[:space:]]+)[[:space:]]+(REG_[A-Z_0-9]+)[[:space:]]*(.*)$ ]]; then
      name="${BASH_REMATCH[1]}"
      type="${BASH_REMATCH[2]}"
      value="${BASH_REMATCH[3]}"

      if [[ "${name,,}" == "path" ]]; then
        continue
      fi

      if f5_is_bash_identifier "$name"; then
        export "$name=$value"
      fi
    fi
  done < <(reg.exe query "$key_path" 2>/dev/null)
}

f5_read_registry_value() {
  local key_path="$1"
  local value_name="$2"
  local line
  local name
  local type
  local value

  while IFS= read -r line; do
    line="$(f5_trim_cr "$line")"

    if [[ "$line" =~ ^[[:space:]]*([^[:space:]]+)[[:space:]]+(REG_[A-Z_0-9]+)[[:space:]]*(.*)$ ]]; then
      name="${BASH_REMATCH[1]}"
      type="${BASH_REMATCH[2]}"
      value="${BASH_REMATCH[3]}"

      if [[ "$name" == "$value_name" ]]; then
        printf '%s' "$value"
        return 0
      fi
    fi
  done < <(reg.exe query "$key_path" /v "$value_name" 2>/dev/null)

  return 1
}

f5_apply_registry_key 'HKLM\System\CurrentControlSet\Control\Session Manager\Environment'
f5_apply_registry_key 'HKCU\Environment'

machine_path=''
user_path=''

if f5_read_registry_value 'HKLM\System\CurrentControlSet\Control\Session Manager\Environment' 'Path' >/tmp/f5_machine_path.$$ 2>/dev/null; then
  machine_path="$(cat /tmp/f5_machine_path.$$)"
fi

if f5_read_registry_value 'HKCU\Environment' 'Path' >/tmp/f5_user_path.$$ 2>/dev/null; then
  user_path="$(cat /tmp/f5_user_path.$$)"
fi

rm -f /tmp/f5_machine_path.$$ /tmp/f5_user_path.$$

if [ -n "$machine_path" ] || [ -n "$user_path" ]; then
  if [ -z "$machine_path" ]; then
    export PATH="$(f5_expand_path "$user_path")"
  elif [ -z "$user_path" ]; then
    export PATH="$(f5_expand_path "$machine_path")"
  else
    export PATH="$(f5_expand_path "$machine_path;$user_path")"
  fi
fi

export USERNAME="$original_username"
export PROCESSOR_ARCHITECTURE="$original_architecture"

echo "Finished."
