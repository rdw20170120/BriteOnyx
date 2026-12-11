#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable assembleManpath && return 0

# shellcheck disable=SC2120
assembleManpath() {
    # Assemble MANPATH environment variable
    requireArguments "${FUNCNAME[0]}" $# 0

    if [[ -z "${boManpathInherited:-}" ]]; then
        boManpathInherited=${MANPATH:-}
        declare -g boManpathInherited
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
    return 0
}
definedStable "${BASH_SOURCE[0]-}" assembleManpath

# Dependencies:
# NONE
