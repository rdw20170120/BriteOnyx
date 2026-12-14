#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable configurePath && return 0

configurePath() {
    # Configure PATH environment variable
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 0

    if [[ -z "${boPathInherited:-}" ]]; then
        boPathInherited=${PATH:-}
        declare -grx boPathInherited
        logDebug "boPathInherited='${boPathInherited}'"
    fi

    # NOTE: The order of these PATH elements matters--a lot, of course
    # The system portion of the PATH is our stable foundation.
    # The BriteOnyx framework portion overrides that,
    # giving us a new stable foundation
    # beyond just the system executables.
    # The user provides their own portion,
    # overriding these foundations to suit their purposes.
    # Finally, any BriteOnyx-supported project
    # activated by the user
    # overrides everything else, since
    # the project is the focus of the user's efforts at the moment and
    # the project needs stability by giving its executables precedence.
    # FIX: Ensure ':' are handled properly, probably using an array
    boPath=
    if [[ -n "${boSystemPath:-}" ]]; then
        # Do not replace PATH at all, IF we do NOT have a system portion
        [[ -n "${boProjectPath:-}" ]] && boPath+=${boProjectPath:-}:
        [[ -n "${boAccountPath:-}" ]] && boPath+=:${boAccountPath:-}:
        [[ -n "${boFrameworkPath:-}" ]] && boPath+=:${boFrameworkPath:-}
        boPath+=:${boSystemPath:-}
    fi
    if [[ -n "${boPath:-}" ]]; then
        declare -g boPath
        logDebug "boPath='${boPath}'"
    fi
    if [[ -n "${boPath:-}" ]]; then
        if [[ "${boPath:-}" != "${PATH:-}" ]]; then
            logDebug "Replacing old PATH"
            logDebug "PATH = ${PATH}"
            PATH=${boPath}
            declare -gx PATH
            logDebug "With new PATH"
            logDebug "PATH = ${PATH}"
        fi
    fi
    # TODO: checkPath --strict
}

definedStable "${BASH_SOURCE[0]-}" configurePath

# Dependencies:
import functionality
# import logging
