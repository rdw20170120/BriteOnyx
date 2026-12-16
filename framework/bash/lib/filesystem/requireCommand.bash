#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable requireCommand && return 0

requireCommand() {
    no_tracing
    # Require command $1
    # $1 = command that is required
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Command=$1

    # TODO: create an `isCommand ` function

    # shellcheck disable=SC2086
    builtin type ${Command} &>/dev/null ||
        abortOnFail $? "Missing command '${Command}'"

    return 0
}
definedStable "${BASH_SOURCE[0]-}" requireCommand

# Dependencies:
import functionality
# import logging
