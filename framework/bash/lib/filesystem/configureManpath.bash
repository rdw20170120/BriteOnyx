#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable configureManpath && return 0

# shellcheck disable=SC2120
configureManpath() {
    no_trace
    # Configure MANPATH environment variable
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 0

    if [[ -z "${boManpathInherited:-}" ]]; then
        boManpathInherited=${MANPATH:-}
        export boManpathInherited
    fi

    # FIX: Ensure ':' are handled properly, probably using an array
    boManpath=
    [[ -n "${boProjectManpath:-}" ]] && boManpath+=${boProjectManpath:-}:
    [[ -n "${boAccountManpath:-}" ]] && boManpath+=:${boAccountManpath:-}:
    [[ -n "${boSystemManpath:-}" ]] && boManpath+=:${boSystemManpath:-}
    [[ -n "${boManpath:-}" ]] && export boManpath=${boManpath}

    if [[ -n "${boManpath:-}" ]]; then
        if [[ "${boManpath:-}" != "${MANPATH:-}" ]]; then
            export MANPATH=${boManpath}
        fi
    fi
    # TODO: checkManpath --strict
}

definedStable "${BASH_SOURCE[0]-}" configureManpath

# Dependencies:
import functionality

configureManpath
