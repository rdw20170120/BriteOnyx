#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2034,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable execute && return 0

# Remember important aspects of our execution context
boHostArch=${ uname -m;}
boHostName=${ hostname -s;}
boOsName=${ uname -s;}
boOsVersion=${ uname -r;}
declare -gr boHostArch=${boHostArch}
declare -gr boHostName=${boHostName}
declare -gr boHost=${boHostArch}_${boHostName}
declare -gr boOsName=${boOsName}
declare -gr boOsVersion=${boOsVersion}
declare -gr boOs=${boOsName}_${boOsVersion}
declare -gr boTerminalName=${TERM_PROGRAM}
declare -gr boTerminalVersion=${TERM_PROGRAM_VERSION}
declare -gr boTerminal=${boTerminalName}_${boTerminalVersion}
declare -gr boUser=${USER}

execute() {
    # NO: no_trace
    # Execute command-with-arguments $@, with error handling

    logAction "Executing: $*"
    "$@" || abortOnFail $? "from: $*"
}

isolate() {
    # NO: no_trace
    # Wrap a command to protect its invocation of Bourne shell, with arguments
    # TODO: Explore whether 'BASH_ENV' could be useful here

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
    isolate command man "$@"
}

definedStable "${BASH_SOURCE[0]-}" execute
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
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash _requireToBeExecuted
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash _requireToBeSourced
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash abort
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash abortOnFail
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash define_tracing
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash defined
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash definedStable
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash executed
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash functionIsStable
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash preprompt
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash reportShellOptions
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash requireFile
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash requireScript
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash sourceRequiredScript
# definedStable "${boHome}"/briteonyx/bash/bootstrap.bash sourced

# Dependencies:
import customize
# Some 'bootstrap.bash' functions are redefined in these modules:
import configureShellOptionsForInteracting
import logging
