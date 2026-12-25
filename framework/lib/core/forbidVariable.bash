#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable forbidVariable && return 0

forbidVariable() {
    # Forbid variable $1
    # $1 = name of variable that is forbidden
    # TODO: Improve
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Name=$1

    local -r Value=${!Name:-undefined_variable}
    [[ "${Value}" == "undefined_variable" ]] ||
        abort "Forbidden variable '${Name}' exists"
}
definedStable "${BASH_SOURCE[0]-}" forbidVariable

# Dependencies:
import functionality
