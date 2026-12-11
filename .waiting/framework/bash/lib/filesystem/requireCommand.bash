#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable requireCommand && return 0

requireCommand() {
    # Require command $1
    # $1 = command that is required
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Command=$1

    # TODO: create an `isCommand ` function

    # shellcheck disable=SC2086
    builtin type ${_Command} &>/dev/null ||
        abortOnFail $? "Missing command '${_Command}'"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" requireCommand

# Dependencies:
# NONE
