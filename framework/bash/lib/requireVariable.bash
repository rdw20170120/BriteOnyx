#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable requireVariable && return 0

requireVariable() {
    # no_tracing
    # Require variable $1
    # $1 = name of variable that is required
    local -r Name=$1

    local -r _Value=${!Name:-something_unexpected}
    [[ ${_Value} != something_unexpected ]] ||
        abort "Undefined variable '${Name}'"
}
definedStable "${BASH_SOURCE[0]-}" requireVariable

# Dependencies
# NONE
