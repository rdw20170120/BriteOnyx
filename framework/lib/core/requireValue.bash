#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable requireValue && return 0

requireValue() {
    no_trace
    # Require value $1
    # $1 = value that is required
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1

    [[ -z "$1" ]] && abort "Missing value"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" requireValue

# Dependencies:
import functionality
