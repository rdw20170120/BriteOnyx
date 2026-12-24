#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable _log && return 0

###################################################################################################
# Define essential variables
# SEE: doc/design-logging.md
# TODO: Reimplement as associative arrays

declare -girx boLogLevelBad=2
declare -girx boLogLevelError=3
declare -girx boLogLevelWarn=4
declare -girx boLogLevelGood=5 # Done
declare -girx boLogLevelInfo=6 # Action, Activity
declare -girx boLogLevelDebug=7
declare -girx boLogLevelTrace=8

declare -girx boLogLevelOff=0
declare -girx boLogLevelAll=9

# We recommend "Info" as the default for production deployments
declare -girx boLogLevelDefault=${boLogLevelInfo}

# NOTE: This is the "master switch" for logging
# Assign 'boLogLevel' a value to control the severity of what actually gets logged (output)
[[ -v boLogLevel ]] || declare -gix boLogLevel=${boLogLevelDefault}

# These logging control variables
# will hold the necessary control codes
# to "flavor" the logging output.
# They are not limited to color,
# but can also include other attributes such as bold.
# Here they are "do nothing" placeholders
# which should be given real values during customization.
# Note that 'boLogControlReset' is reserved for "return to normal".
[[ -v boLogControlBad ]] || declare -gx boLogControlBad=
[[ -v boLogControlDebug ]] || declare -gx boLogControlDebug=
[[ -v boLogControlError ]] || declare -gx boLogControlError=
[[ -v boLogControlGood ]] || declare -gx boLogControlGood=
[[ -v boLogControlInfo ]] || declare -gx boLogControlInfo=
[[ -v boLogControlReset ]] || declare -gx boLogControlReset=
[[ -v boLogControlTrace ]] || declare -gx boLogControlTrace=
[[ -v boLogControlWarn ]] || declare -gx boLogControlWarn=

###################################################################################################
# Replace base logging functions (defined in 'bootstrap.bash')

_log() {
    no_trace
    # Log message $1 at severity level $2 (plus a couple of other arguments for details)
    # $1 = message to log
    # $2 = severity (just one letter)
    # $3 = level (0=nothing, 1=only highest, 7+=everything)
    # $4 = terminal control codes to match severity level styling
    if (($# != 4)); then
        abort "'${FUNCNAME[0]}' requires 4 arguments instead of $#"
    fi
    local -r Text="$1"
    local -r Severity="$2"
    local -ir Level="$3"
    local -r Control="$4"

    # TODO: Implement a log file that receives everything, if configured
    if (("${Level}" <= "${boLogLevel}")); then
        if [[ -v NO_TIME ]]; then
            local -r Timestamp=NO_TIME
        else
            # TODO: Implement a "time" module
            # shellcheck disable=SC2312
            local -r Timestamp=${ date -u +"%Y%m%d %H%M%SZ";}
        fi
        local -r Output="${Timestamp} ${Severity}| ${Text}"
        if [[ -v NO_COLOR ]]; then
            echo "${Output}" >&2
        else
            # TODO: Consider displaying prefix in a different color
            echo "${Control}${Output}${boLogControlReset}" >&2
        fi
    fi
}

logDebug() {
    no_trace
    # Log message $1 at DEBUG severity level
    # $1 = message to log
    # shellcheck disable=SC2086
    _log "$1" "D" ${boLogLevelDebug} "${boLogControlDebug}"
}

logError() {
    no_trace
    # Log message $1 at ERROR severity level
    # $1 = message to log
    # shellcheck disable=SC2086
    _log "$1" "E" ${boLogLevelError} "${boLogControlError}"
}

logInfo() {
    no_trace
    # Log message $1 at INFO severity level
    # $1 = message to log
    # shellcheck disable=SC2086
    _log "$1" "I" ${boLogLevelInfo} "${boLogControlInfo}"
}

logTrace() {
    no_trace
    # Log message $1 at TRACE severity level
    # $1 = message to log
    # shellcheck disable=SC2086
    _log "$1" "T" ${boLogLevelTrace} "${boLogControlTrace}"
}

logWarn() {
    no_trace
    # Log message $1 at WARN severity level
    # $1 = message to log
    # shellcheck disable=SC2086
    _log "$1" "W" ${boLogLevelWarn} "${boLogControlWarn}"
}

###################################################################################################
# Add new logging functions

isTracing() {
    no_trace
    ((${boLogLevel} >= ${boLogLevelTrace}))
}

logAction() {
    no_trace
    # Log message $1 about a script action
    # $1 = message
    logInfo "$1"
}

logActivity() {
    no_trace
    # Log message $1 about a script activity
    # $1 = message
    logInfo "Begin: $1..."
}

logBad() {
    no_trace
    # Log message $1 at BAD severity level
    # $1 = message to log
    # shellcheck disable=SC2086
    _log "$1" "B" ${boLogLevelBad} "${boLogControlBad}"
}

logDone() {
    no_trace
    # Log message $1 about successfully completing a script activity
    # $1 = message
    logGood "Done: $1"
}

logGood() {
    no_trace
    # Log message $1 at GOOD severity level
    # $1 = message to log
    # shellcheck disable=SC2086
    _log "$1" "G" ${boLogLevelGood} "${boLogControlGood}"
}

logUnavailable() {
    # Log message that command $1 is unavailable
    # $1 = command that is unavailable
    logWarn "Skipping, missing command '$1'"
}

logValue() {
    no_trace
    # Log the value $1 described as $2
    # $1 = value to log
    # $2 = description of that value
    logDebug "'$2' = '$1'"
}

logVariable() {
    no_trace
    # Log the name and value of variable $1
    # $1 = name of variable to log
    local -r Name=$1

    requireVariable "${Name}"
    logValue "${!Name}" "${Name}"
}

definedStable "${BASH_SOURCE[0]-}" _log
definedStable "${BASH_SOURCE[0]-}" isTracing
definedStable "${BASH_SOURCE[0]-}" logAction
definedStable "${BASH_SOURCE[0]-}" logActivity
definedStable "${BASH_SOURCE[0]-}" logBad
definedStable "${BASH_SOURCE[0]-}" logDebug
definedStable "${BASH_SOURCE[0]-}" logDone
definedStable "${BASH_SOURCE[0]-}" logError
definedStable "${BASH_SOURCE[0]-}" logGood
definedStable "${BASH_SOURCE[0]-}" logInfo
definedStable "${BASH_SOURCE[0]-}" logTrace
definedStable "${BASH_SOURCE[0]-}" logUnavailable
definedStable "${BASH_SOURCE[0]-}" logValue
definedStable "${BASH_SOURCE[0]-}" logVariable
definedStable "${BASH_SOURCE[0]-}" logWarn

# Dependencies:
import requireCommand
import requireVariable
requireCommand date
