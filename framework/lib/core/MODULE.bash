#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2034,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable execute && return 0

# Remember important aspects of our execution context
boSystemHostArch=${ uname -m;}
boSystemHostName=${ hostname -s;}
boSystemOsName=${ uname -s;}
boSystemOsVersion=${ uname -r;}
export boSystemHostArch=${boSystemHostArch}
export boSystemHostName=${boSystemHostName}
export boSystemHost=${boSystemHostArch}_${boSystemHostName}
export boSystemOsName=${boSystemOsName}
export boSystemOsVersion=${boSystemOsVersion}
export boSystemOs=${boSystemOsName}_${boSystemOsVersion}
export boTerminalName=${TERM_PROGRAM:-UNKNOWN}
export boTerminalVersion=${TERM_PROGRAM_VERSION:-UNKNOWN}
export boTerminal=${boTerminalName}_${boTerminalVersion}
export boSystemUser=${USER:-UNKNOWN}

# Remember "stamps" that we can use in filenames when we capture useful information
export boStampLong=${boSystemHost}-${boSystemOs}-${boTerminal}-${boSystemUser}
export boStampShort=${boSystemHostArch}-${boSystemOsName}

execute() {
    # NO: no_trace
    # Execute command-with-arguments $@, with error handling
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1 -1

    logAction "Executing: $*"
    "$@" || abortOnFail $? "from: $*"
}

from() {
    # TODO: Enhance with '--pair'
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 2 -1
    requireVariable "$1"
    local -n Ref=$1
    local -r Invocable=$2
    shift 2

    # shellcheck disable=SC2086
    ${Invocable} "$@" "${Ref}"
}

isolate() {
    # NO: no_trace
    # Execute command-with-arguments $@, with error handling,
    # wrapped to protect its invocation of Bourne shell
    # TODO: Research whether 'BASH_ENV' could be useful here
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1 -1

    logAction "Isolating: $*"
    local Environment=
    Environment+=" COLORTERM=${COLORTERM:-}"
    Environment+=" HOME=${HOME:-}"
    Environment+=" LANG=${LANG:-}"
    Environment+=" LOGNAME=${LOGNAME:-}"
    Environment+=" MANPATH=${MANPATH:-}"
    Environment+=" PATH=${PATH:-}"
    Environment+=" PWD=${PWD:-}"
    Environment+=" TERM=${TERM:-}"
    Environment+=" TERMINFO=${TERMINFO:-}"
    Environment+=" TERM_PROGRAM=${TERM_PROGRAM:-}"
    Environment+=" TERM_PROGRAM_VERSION=${TERM_PROGRAM_VERSION:-}"
    Environment+=" TMPDIR=${TMPDIR:-}"
    Environment+=" USER=${USER:-}"
    Environment+=" XDG_BIN_HOME=${XDG_BIN_HOME:-}"
    Environment+=" XDG_CACHE_HOME=${XDG_CACHE_HOME:-}"
    Environment+=" XDG_CONFIG_DIRS=${XDG_CONFIG_DIRS:-}"
    Environment+=" XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-}"
    Environment+=" XDG_DATA_DIRS=${XDG_DATA_DIRS:-}"
    Environment+=" XDG_DATA_HOME=${XDG_DATA_HOME:-}"
    Environment+=" XDG_STATE_HOME=${XDG_STATE_HOME:-}"
    # shellcheck disable=SC2086
    env -i ${Environment} "$@" || abortOnFail $? "from: env ... $*"
}

man() {
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1 -1
    isolate command man "$@"
}

definedStable "${BASH_SOURCE[0]-}" execute
definedStable "${BASH_SOURCE[0]-}" from
definedStable "${BASH_SOURCE[0]-}" isolate
definedStable "${BASH_SOURCE[0]-}" man

# Declare some bootstrap functions to be stable now,
# Unless they are redefined elsewhere
#
# From 'bootstrap.bash':
# NO: _log in 'logging.bash'
# NO: configureShellOptionsForInteracting in 'configureShellOptionsForInteracting.bash'
# NO: configureShellOptionsForScripting in 'configureShellOptionsForInteracting.bash'
# NO: logDebug in 'logging.bash'
# NO: logError in 'logging.bash'
# NO: logInfo in 'logging.bash'
# NO: logTrace in 'logging.bash'
# NO: logWarn in 'logging.bash'
# NO: requirePathname in 'requirePathname.bash'
#
# TODO: Test whether this is actually necessary (can they remain unstable?)
# definedStable "${boHome}"/briteonyx/bootstrap.bash _requireToBeExecuted
# definedStable "${boHome}"/briteonyx/bootstrap.bash _requireToBeSourced
# definedStable "${boHome}"/briteonyx/bootstrap.bash abort
# definedStable "${boHome}"/briteonyx/bootstrap.bash abortOnFail
# definedStable "${boHome}"/briteonyx/bootstrap.bash define_tracing
# definedStable "${boHome}"/briteonyx/bootstrap.bash defined
# definedStable "${boHome}"/briteonyx/bootstrap.bash definedStable
# definedStable "${boHome}"/briteonyx/bootstrap.bash executed
# definedStable "${boHome}"/briteonyx/bootstrap.bash functionIsStable
# definedStable "${boHome}"/briteonyx/bootstrap.bash preprompt
# definedStable "${boHome}"/briteonyx/bootstrap.bash reportShellOptions
# definedStable "${boHome}"/briteonyx/bootstrap.bash requireFile
# definedStable "${boHome}"/briteonyx/bootstrap.bash requireScript
# definedStable "${boHome}"/briteonyx/bootstrap.bash sourceRequiredScript
# definedStable "${boHome}"/briteonyx/bootstrap.bash sourced

# Dependencies:
import customize
import functionality
# Some 'bootstrap.bash' functions are redefined in these modules:
import configureShellOptionsForInteracting
import logging
