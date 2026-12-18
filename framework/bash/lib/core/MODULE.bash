#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable execute && return 0

execute() {
    # NO: no_trace
    # Execute command-with-arguments $@, with error handling

    logAction "Executing: $*"
    "$@" || abortOnFail $? "from: $*"
}

isolate() {
    # NO: no_trace
    # Wrap a command to protect its invocation of Bourne shell, with arguments
    # TODO: Implement
    env -i -S '' "$@"
}

definedStable "${BASH_SOURCE[0]-}" execute
definedStable "${BASH_SOURCE[0]-}" isolate

# Declare some bootstrap functions to be stable now,
# Unless they are redefined elsewhere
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
# Some 'bootstrap.bash' functions are redefined in these modules:
import configureShellOptionsForInteracting
import logging
