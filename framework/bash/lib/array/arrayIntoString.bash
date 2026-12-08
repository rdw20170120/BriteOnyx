#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:

# TODO: Implement this

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable arrayIntoString && return 0

# shellcheck disable=SC2120
arrayIntoString() {
    # Convert array $1 into string $2 using separator $3
    # $1 = variable name of array
    # $2 = variable name of string
    # $3 = separator character (optional, default ':')
    requireArguments "${FUNCNAME[0]}" $# 2 3
    local -r VarArray=$1
    local -r VarString=$2
    if (($# == 3)); then
        local -r Separator=$3
    else
        local -r Separator=':'
    fi
    ((${#Separator} == 1)) || fail 1 "Separator '${Separator}' must be one character"

    local -i First=1
    local Item
    local -n Items=${VarArray}
    local Result

    for Item in "${Items[@]}"; do
        [[ -n "${Item}" ]] || continue
        if ((First)); then
            Result=${Item}
            First=0
        else
            Result+=${Separator}${Item}
        fi
    done

    printf -v "${VarString}" '%s' "${Result}"
    return 0
}
definedStable "${BASH_SOURCE[0]-}" arrayIntoString

# Dependencies:
# NONE
