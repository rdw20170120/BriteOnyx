#!/usr/bin/env bash
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

###################################################################################################
# Establish reference to framework library of Bash functions
# shellcheck disable=SC2154
boFrameworkLib=${boFramework}/bash/lib
declare -gr boFrameworkLib

###################################################################################################

_checkForLibrary() {
    # Maybe import the Bash library functions associated with name $2 in directory $1
    # $1 = directory that might contain library script
    # $2 = name that might be associated with library script
    requireArguments "${FUNCNAME[0]}" $# 2
    local _Dir=$1
    local _Name=$2

    [[ -v boIsDebugging ]] &&
        logDebug "Checking for Bash library at '${_Dir}/${_Name}'"
    [[ -d "${_Dir}" ]] || return 1
    [[ -f "${_Dir}/${_Name}" ]] || return 1

    # Set calling function's local variable as result
    _Script=${_Dir}/${_Name}
    return 0
}

functionIsStable() {
    # Return whether function $1 is stable,
    # according to BriteOnyx 'import' convention
    # $1 = function name
    requireArguments "${FUNCNAME[0]}" $# 1
    local _Function=$1

    # NOTE: A function is considered "stable" ONLY if it is defined AND 'readonly'
    # If a function is NOT 'readonly', then it may be replaced (unstable)
    # So stable replacements MUST 'declare' with at least the '-fr' flags
    # shellcheck disable=SC2086
    if declare -F | grep -w ${_Function} >/dev/null; then
        if declare -Fr | grep -w ${_Function} >/dev/null; then
            [[ -v boIsDebugging ]] &&
                logDebug "Function '${_Function}' is defined and stable"
            return 0
        else
            [[ -v boIsDebugging ]] &&
                logDebug "Function '${_Function}' is defined but NOT stable"
        fi
    else
        [[ -v boIsDebugging ]] &&
            logDebug "Function '${_Function}' is NOT defined"
    fi

    return 1
}

import() {
    # Import the Bash library functions associated with name $1
    # $1 = (partial) name of library script
    # TODO: Add support for account-specific and project-specific libraries
    requireArguments "${FUNCNAME[0]}" $# 1
    local _Name=$1

    local _Script=
    _checkForLibrary "${boFrameworkLib}" "${_Name}" ||
        _checkForLibrary "${boFrameworkLib}" "${_Name}".bash ||
        _checkForLibrary "${boFrameworkLib}/${_Name}" 'MODULE.bash' ||
        {
            fail 1 "Could not find a framework library for '${_Name}'"
        }
    sourceRequiredScript "${_Script}"
}

###################################################################################################
# 'define' all the functions at the end, so this behaves like a module (they can call each other)
definedStable "${BASH_SOURCE[0]-}" _checkForLibrary
definedStable "${BASH_SOURCE[0]-}" functionIsStable
definedStable "${BASH_SOURCE[0]-}" import
