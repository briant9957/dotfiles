#!/bin/bash

set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
profile_source_dir="$repo_dir/iterm2/profiles"
profile_target_dir="$HOME/Library/Application Support/iTerm2/DynamicProfiles"
zsh_plugins_file="$repo_dir/zsh/plugins.zsh"
zsh_prompt_file="$repo_dir/zsh/prompt.zsh"
zshrc_file="$HOME/.zshrc"
zshrc_block_start="# >>> dotfiles zsh plugins >>>"
zshrc_block_end="# <<< dotfiles zsh plugins <<<"
zsh_prompt_block_start="# >>> dotfiles zsh prompt >>>"
zsh_prompt_block_end="# <<< dotfiles zsh prompt <<<"

if [[ ! -d "$profile_source_dir" ]]; then
  echo "Missing profile source directory: $profile_source_dir" >&2
  exit 1
fi

mkdir -p "$profile_target_dir"

shopt -s nullglob
profiles=("$profile_source_dir"/*.json "$profile_source_dir"/*.plist)

if [[ ${#profiles[@]} -eq 0 ]]; then
  echo "No iTerm2 profile files found in $profile_source_dir" >&2
  exit 1
fi

for source_path in "${profiles[@]}"; do
  case "$source_path" in
    *.json)
      ruby -rjson -e 'JSON.parse(File.read(ARGV.fetch(0)))' "$source_path"
      ;;
    *)
      plutil -lint "$source_path" >/dev/null
      ;;
  esac

  target_path="$profile_target_dir/$(basename "$source_path")"

  if [[ -L "$target_path" ]]; then
    current_target="$(readlink "$target_path")"
    if [[ "$current_target" == "$source_path" ]]; then
      echo "Already linked: $target_path"
      continue
    fi
    rm "$target_path"
  elif [[ -e "$target_path" ]]; then
    backup_path="$target_path.backup.$(date +%Y%m%d%H%M%S)"
    mv "$target_path" "$backup_path"
    echo "Backed up existing file: $backup_path"
  fi

  ln -s "$source_path" "$target_path"
  echo "Linked: $target_path -> $source_path"
done

echo "iTerm2 Dynamic Profiles are installed."

if [[ ! -f "$zsh_plugins_file" ]]; then
  echo "Missing zsh plugin file: $zsh_plugins_file" >&2
  exit 1
fi

if [[ ! -f "$zsh_prompt_file" ]]; then
  echo "Missing zsh prompt file: $zsh_prompt_file" >&2
  exit 1
fi

if [[ ! -f "$zshrc_file" ]]; then
  touch "$zshrc_file"
  echo "Created: $zshrc_file"
fi

if grep -Fq "$zshrc_block_start" "$zshrc_file"; then
  echo "Zsh plugin source block already exists: $zshrc_file"
else
  backup_path="$zshrc_file.backup.$(date +%Y%m%d%H%M%S)"
  cp "$zshrc_file" "$backup_path"

  {
    printf '\n%s\n' "$zshrc_block_start"
    printf 'if [ -r "%s" ]; then\n' "$zsh_plugins_file"
    printf '  source "%s"\n' "$zsh_plugins_file"
    printf 'fi\n'
    printf '%s\n' "$zshrc_block_end"
  } >> "$zshrc_file"

  echo "Backed up zshrc: $backup_path"
  echo "Added zsh plugin source block: $zshrc_file"
fi

if grep -Fq "$zsh_prompt_block_start" "$zshrc_file"; then
  echo "Zsh prompt source block already exists: $zshrc_file"
else
  backup_path="$zshrc_file.backup.$(date +%Y%m%d%H%M%S)"
  cp "$zshrc_file" "$backup_path"

  {
    printf '\n%s\n' "$zsh_prompt_block_start"
    printf 'if [ -r "%s" ]; then\n' "$zsh_prompt_file"
    printf '  source "%s"\n' "$zsh_prompt_file"
    printf 'fi\n'
    printf '%s\n' "$zsh_prompt_block_end"
  } >> "$zshrc_file"

  echo "Backed up zshrc: $backup_path"
  echo "Added zsh prompt source block: $zshrc_file"
fi
