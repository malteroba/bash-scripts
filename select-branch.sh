#!/bin/sh

dir="$(dirname "$(realpath "$0")")"

selectedLine=$("$dir/list-branches.sh" | fzf --height ~100%)

branch=$(printf '%s\n' "$selectedLine" | awk '{print $1}')

printf '%s\n' "$branch"
