#!/bin/sh

git branch | while IFS= read -r line
do
    branch=$(printf '%s\n' "$line" | sed 's/^[* ]*//')

    aheadBehind=$(git rev-list --left-right --count "origin/main...$branch")

    set -- $aheadBehind
    behind=$1
    ahead=$2

    printf '%s;%s;|;%s\n' "$branch" "$ahead" "$behind"
done | column -t -s ';'
