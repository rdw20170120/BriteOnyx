#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable requireValue && return 0

requireValue() {
    # Require value $1
    # $1 = value that is required
    requireArguments "${FUNCNAME[0]}" $# 1

    [[ -z "$1" ]] && fail 1 "Missing value"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" requireValue

# Dependencies:
# NONE
