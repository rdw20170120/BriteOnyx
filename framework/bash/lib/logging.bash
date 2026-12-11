#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"

###################################################################################################
# Define essential variables

[[ -v boLogLevel ]] || declare -gx boLogLevel=5

# Note that these variables are prefixed with `_`
# to make them "private" (by convention)
# so that they will (less) pollute the output
# of commands that list variables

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
    # Log message $1 at priority level $2 (plus a couple of other arguments for details)
    # $1 = message to log
    # $2 = priority (just one letter)
    # $3 = level (0=nothing, 1=only highest, 7+=everything)
    # $4 = terminal control codes to match priority level styling
    if (($# != 4)); then
        abort "'${FUNCNAME[0]}' requires 4 arguments instead of $#"
    fi
    local -r _Text="$1"
    local -r _Priority="$2"
    local -ir _Level="$3"
    local -r _Control="$4"

    if (("${_Level}" <= "${boLogLevel}")); then
        if [[ -v NO_TIME ]]; then
            local -r _Timestamp=NO_TIME
        else
            # TODO: Switch to `gdate` to add nanoseconds
            # shellcheck disable=SC2312
            local -r _Timestamp=$(date -u +"%Y%m%d %H%M%SZ")
        fi
        local -r _Output="${_Timestamp} ${_Priority}| ${_Text}"
        if [[ -v NO_COLOR ]]; then
            echo "${_Output}" >&2
        else
            # TODO: Consider displaying prefix in a different color
            echo "${_Control}${_Output}${_boColorReset}" >&2
        fi
    fi
}

logDebug() {
    # Log message $1 at DEBUG priority level
    # $1 = message to log
    _log "$1" "D" 7 "${_boColorDebug}"
}

logError() {
    # Log message $1 at ERROR priority level
    # $1 = message to log
    _log "$1" "E" 2 "${_boColorError}"
}

logInfo() {
    # Log message $1 at INFO priority level
    # $1 = message to log
    _log "$1" "I" 4 "${_boColorInfo}"
}

logTrace() {
    # Log message $1 at TRACE priority level
    # $1 = message to log
    _log "$1" "T" 6 "${_boColorTrace}"
}

logWarn() {
    # Log message $1 at WARN priority level
    # $1 = message to log
    _log "$1" "W" 3 "${_boColorWarn}"
}

###################################################################################################
# Add new logging functions

logBad() {
    # Log message $1 at BAD priority level
    # $1 = message to log
    _log "$1" "B" 1 "${_boColorBad}"
}

logDone() {
    # Log message $1 about successfully completing a script activity
    # $1 = message
    logGood "$1"
}

logGood() {
    # Log message $1 at GOOD priority level
    # $1 = message to log
    _log "$1" "G" 5 "${_boColorGood}"
}

###################################################################################################
declare -fx _log
declare -fx logBad
declare -fx logDebug
declare -fx logError
declare -fx logGood
declare -fx logInfo
declare -fx logTrace
declare -fx logWarn
