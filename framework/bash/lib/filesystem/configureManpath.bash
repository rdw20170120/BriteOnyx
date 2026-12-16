#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable configureManpath && return 0

# shellcheck disable=SC2120
configureManpath() {
    no_tracing
    # Configure MANPATH environment variable
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 0

    if [[ -z "${boManpathInherited:-}" ]]; then
        boManpathInherited=${MANPATH:-}
        declare -grx boManpathInherited
    fi

    # FIX: Ensure ':' are handled properly, probably using an array
    boManpath=
    [[ -n "${boProjectManpath:-}" ]] && boManpath+=${boProjectManpath:-}:
    [[ -n "${boAccountManpath:-}" ]] && boManpath+=:${boAccountManpath:-}:
    [[ -n "${boSystemManpath:-}" ]] && boManpath+=:${boSystemManpath:-}
    [[ -n "${boManpath:-}" ]] && declare -g boManpath=${boManpath}

    if [[ -n "${boManpath:-}" ]]; then
        if [[ "${boManpath:-}" != "${MANPATH:-}" ]]; then
            MANPATH=${boManpath}
            declare -gx MANPATH
        fi
    fi
    # TODO: checkManpath --strict
}
definedStable "${BASH_SOURCE[0]-}" configureManpath

# Dependencies:
import functionality
import logging

configureManpath
