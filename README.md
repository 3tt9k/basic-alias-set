# basic-alias-set

A commented alias set for `ls`, `grep` and `git`, loaded from one entry file.
Each group is a separate script, so a single group can be copied without the rest.

## Quick start

```sh
git clone https://github.com/3tt9k/basic-alias-set ~/.config/basic-aliases
printf '%s\n' '[ -f ~/.config/basic-aliases/.bash_aliases ] && . ~/.config/basic-aliases/.bash_aliases' >> ~/.bashrc
exec bash -l
```

Confirm the load with a filtered listing:

```sh
alias | grep -E '^(ls|ll|gs)=' | sort
```

```
alias gs='git status -sb'
alias ll='ls -lh'
alias ls='ls --color=auto'
```

## Alias groups

| File | Covers | Sample aliases |
| --- | --- | --- |
| `aliases/search.sh` | listing, navigation, text search | `ll`, `la`, `grepr` |
| `aliases/git.sh` | short git verbs | `gs`, `gd`, `gl` |

The entry file sources every `aliases/*.sh` in sorted order and sets
`BASIC_ALIASES_LOADED` so a second source is a no-op.

## CSV inventory

`bin/alias-report.sh` walks the group files and prints the alias table as CSV:

```sh
./bin/alias-report.sh | head -n 4
```

```
group,name,definition
search,ls,'ls --color=auto'
search,ll,'ls -lh'
search,la,'ls -lah'
```

Definitions stay quoted, so a comma inside an alias survives the export.

## Checks

```sh
./bin/check-aliases.sh
```

The script runs `bash -n` over every shell file, rejects duplicate alias
names, verifies that each group listed in `config/alias-groups.json` exists,
and confirms the report header.

## Notes and limitations

- GNU colour flags are assumed; on BSD userlands change the two `--color` lines.
- Group files return early when the shell is not interactive.
- Aliases do not expand in scripts, so keep reusable logic in functions.
