#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable forbidPathname && return 0

forbidPathname() {
    # no_tracing
    # Forbid pathname $1
    # $1 = pathname that must not exist
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Pathname=$1

    [[ ! -e "${Pathname}" ]] ||
        abort "Existing forbidden pathname '${Pathname}'"
}
definedStable "${BASH_SOURCE[0]-}" forbidPathname

# Dependencies:
import functionality
