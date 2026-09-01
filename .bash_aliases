# shellcheck shell=bash
# Entry file for the alias set. Source it from ~/.bashrc:
#   [ -f ~/.config/basic-aliases/.bash_aliases ] && . ~/.config/basic-aliases/.bash_aliases

[ -n "${BASIC_ALIASES_LOADED:-}" ] && return 0
BASIC_ALIASES_LOADED=1

_basic_aliases_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-$0}")" && pwd)

if [ -d "$_basic_aliases_dir/aliases" ]; then
    for _basic_aliases_file in "$_basic_aliases_dir"/aliases/*.sh; do
        [ -r "$_basic_aliases_file" ] || continue
        # shellcheck source=/dev/null
        . "$_basic_aliases_file"
    done
fi

unset _basic_aliases_dir _basic_aliases_file
