#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:

# TODO: Implement this

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable arrayFromString && return 0

# shellcheck disable=SC2120
arrayFromString() {
    # Convert string $1 into array $2 using separator $3
    # $1 = variable name of string
    # $2 = variable name of array
    # $3 = separator character (optional, default ':')
    requireArguments "${FUNCNAME[0]}" $# 2 3
    local -r VarString=$1
    local -r VarArray=$2
    if (($# == 3)); then
        local -r Separator=$3
    else
        local -r Separator=':'
    fi
    ((${#Separator} == 1)) || fail 1 "Separator '${Separator}' must be one character"

    local -n Items=${VarArray}
    Items=()

    # Split explicitly so that
    # leading, trailing, and repeated separators
    # produce NO empty array elements
    local Rest=${VarString}
    while [[ "${Rest}" == *"${Separator}"* ]]; do
        Field=${Rest%%"${Separator}"*}
        [[ -n "${Field}" ]] && Items+=("${Field}")
        Rest=${Rest#*"${Separator}"}
    done
    [[ -n "${Rest}" ]] && Items+=("${Rest}")

    return 0
}
definedStable "${BASH_SOURCE[0]-}" arrayFromString

# Dependencies:
# NONE
