#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable _log && return 0

###################################################################################################
# Define essential variables

# NOTE: This is the "master switch" for logging
# Assign 'boLogLevel' a value to control the severity of what actually gets logged (output)
[[ -v boLogLevel ]] || declare -gx boLogLevel=6

# Note that these variables are prefixed with `_`
# to make them "private" (by convention)
# so that they will (less) pollute the output
# of commands that list variables
# These are "do nothing" placeholders
# which should be given real values during customization.
[[ -v _boColorBad ]] || declare -gx _boColorBad=
[[ -v _boColorDebug ]] || declare -gx _boColorDebug=
[[ -v _boColorError ]] || declare -gx _boColorError=
[[ -v _boColorGood ]] || declare -gx _boColorGood=
[[ -v _boColorInfo ]] || declare -gx _boColorInfo=
[[ -v _boColorReset ]] || declare -gx _boColorReset=
[[ -v _boColorTrace ]] || declare -gx _boColorTrace=
[[ -v _boColorWarn ]] || declare -gx _boColorWarn=

###################################################################################################
# Replace base logging functions (defined in 'bootstrap.bash')

_log() {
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

    if (("${Level}" <= "${boLogLevel}")); then
        if [[ -v NO_TIME ]]; then
            local -r Timestamp=NO_TIME
        else
            # TODO: Implement a "time" module
            # shellcheck disable=SC2312
            local -r Timestamp=$(date -u +"%Y%m%d %H%M%SZ")
        fi
        local -r Output="${Timestamp} ${Severity}| ${Text}"
        if [[ -v NO_COLOR ]]; then
            printf '%s\n' "${Output}" >&2
        else
            # TODO: Consider displaying prefix in a different color
            printf '%s\n' "${Control}${Output}${_boColorReset}" >&2
        fi
    fi
}

logDebug() {
    # Log message $1 at DEBUG severity level
    # $1 = message to log
    _log "$1" "D" 7 "${_boColorDebug}"
}

logError() {
    # Log message $1 at ERROR severity level
    # $1 = message to log
    _log "$1" "E" 3 "${_boColorError}"
}

logInfo() {
    # Log message $1 at INFO severity level
    # $1 = message to log
    _log "$1" "I" 6 "${_boColorInfo}"
}

logTrace() {
    # Log message $1 at TRACE severity level
    # $1 = message to log
    _log "$1" "T" 8 "${_boColorTrace}"
}

logWarn() {
    # Log message $1 at WARN severity level
    # $1 = message to log
    _log "$1" "W" 4 "${_boColorWarn}"
}

###################################################################################################
# Add new logging functions

isTracing() {
    ((boLogLevel >= 8))
}

logAction() {
    # Log message $1 about a script action
    # $1 = message
    logInfo "$1"
}

logActivity() {
    # Log message $1 about a script activity
    # $1 = message
    logInfo "$1..."
}

logBad() {
    # Log message $1 at BAD severity level
    # $1 = message to log
    _log "$1" "B" 2 "${_boColorBad}"
}

logDone() {
    # Log message $1 about successfully completing a script activity
    # $1 = message
    logGood "$1"
}

logGood() {
    # Log message $1 at GOOD severity level
    # $1 = message to log
    _log "$1" "G" 5 "${_boColorGood}"
}

logValue() {
    # Log the value $1 described as $2
    # $1 = value to log
    # $2 = description of that value
    logDebug "'$2' = '$1'"
}

logVariable() {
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
definedStable "${BASH_SOURCE[0]-}" logValue
definedStable "${BASH_SOURCE[0]-}" logVariable
definedStable "${BASH_SOURCE[0]-}" logWarn

# Dependencies:
import requireCommand
import requireVariable
requireCommand date

###################################################################################################
# We are imitating Syslog, to some degree.
# REF: https://en.wikipedia.org/wiki/Syslog
#
# 0 = Emergency
# 1 = Alert
# 2 = Critical
# 3 = Error
# 4 = Warning
# 5 = Notice
# 6 = Informational
# 7 = Debug
#
# We do not need that many levels.
# Syslog does not have a "Trace" level.
# We have added it,
# but I agree with the sentiment that
# it should be the lowest severity.
#
# We also agree with the sentiment that
# programs should be silent
# unless they really have something to say.
#
# My severity levels are:
# 2 = Bad
# 3 = Error
# 4 = Warn
# 5 = Good (Done)
# 6 = Info (Action, Activity)
# 7 = Debug
# 8 = Trace
#
# We do not have levels 0 or 1.
# Level 0 can be practically considered to be "Off"
# as is level 1 (for now).
