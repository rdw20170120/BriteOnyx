#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable called && return 0

called() {
    # no_tracing
    # Acknowledge that function $1 was called with remaining arguments
    # $1 = function name from FUNCNAME[0]

    if isTracing; then
        local -r Function=$1
        shift 1
        local -r Count=$#
        logTrace "'${Function}'(${Count}): '$*'"
        # TODO: Consider logging arguments here
    fi
}

logArgument() {
    # no_tracing
    # Log argument with value $1, index $2, described as $3
    # $1 = argument value
    # $2 = argument positional index
    # $3 = description of that value
    if (($# != 3)); then
        abort "'${FUNCNAME[0]}' requires 3 arguments instead of $#"
    fi
    logTrace "$2 $3 = '$1'"
}

requireArguments() {
    # no_tracing
    # Require that function $1 received expected number of arguments
    # $1 = function name (from FUNCNAME[0])
    # $2 = actual number of arguments received by caller (from $#)
    # $3 = expected minimum number of arguments
    # $4 = expected maximum number of arguments (optional, <0 for unlimited)
    if (($# < 3)) || ((4 < $#)); then
        abort "'${FUNCNAME[0]}' requires 3-4 arguments instead of $#"
    fi
    local -r Function=$1
    local -ir Actual=$2
    local -ir Minimum=$3
    if (($# == 4)); then
        local -ir Maximum=$4
    else
        local -ir Maximum=$3
    fi

    if ((${Maximum} < 0)); then
        logTrace "'${Function}' received ${Actual} of at least ${Minimum} argument(s)"
        # A maximum of less than 0 arguments means unlimited
        if ((${Actual} < ${Minimum})); then
            abort "'${Function}' requires at least ${Minimum} argument(s) instead of ${Actual}"
        fi
    else
        logTrace "'${Function}' received ${Actual} of ${Minimum}-${Maximum} argument(s)"
        if ((${Actual} < ${Minimum})) || ((${Maximum} < ${Actual})); then
            abort "'${Function}' requires ${Minimum}-${Maximum} argument(s) instead of ${Actual}"
        fi
    fi
}

definedStable "${BASH_SOURCE[0]-}" called
definedStable "${BASH_SOURCE[0]-}" logArgument
definedStable "${BASH_SOURCE[0]-}" requireArguments

# Dependencies:
# import logging
