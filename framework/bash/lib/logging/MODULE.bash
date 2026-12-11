#!/usr/bin/env bash
# shellcheck disable=SC2004
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable _log && return 0

###################################################################################################
# TODO: Implement logOutput that logs the output of a command with arguments

[[ -v boLogLevel ]] || declare -g boLogLevel=5

# NOTE: These variables are prefixed with `_`
# to make them "private"
# so that they will "less" pollute the output
# of various commands that list variables
# TODO: Assign generic defaults to these

[[ -v _boColorBad ]] || declare -g _boColorBad=
[[ -v _boColorDebug ]] || declare -g _boColorDebug=
[[ -v _boColorError ]] || declare -g _boColorError=
[[ -v _boColorGood ]] || declare -g _boColorGood=
[[ -v _boColorInfo ]] || declare -g _boColorInfo=
[[ -v _boColorTrace ]] || declare -g _boColorTrace=
[[ -v _boColorWarn ]] || declare -g _boColorWarn=

[[ -v _boColorReset ]] || {
    _boColorReset=$(tput sgr0)
    declare -g _boColorReset
}

###################################################################################################

_log() {
    # Log message $1 at priority level $2 (plus a couple of other arguments for details)
    # $1 = message to log
    # $2 = priority (just one letter)
    # $3 = level (0=nothing, 1=only highest, 7+=everything)
    # $4 = terminal control codes to match priority level styling
    # NO: requireArguments "${FUNCNAME[0]}" $# 4
    if (($# != 4)); then
        fail 1 "'${FUNCNAME[0]}' requires 4 arguments instead of $#"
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
            >&2 echo "${_Output}"
        else
            # TODO: Consider displaying prefix in a different color
            >&2 echo "${_Control}${_Output}${_boColorReset}"
        fi
    fi

    return 0
}

###################################################################################################
# Base logging functions

logBad() {
    # Log message $1 at BAD priority level
    # $1 = message to log
    requireArguments "${FUNCNAME[0]}" $# 1
    _log "$1" "B" 1 "${_boColorBad}"
}

logDebug() {
    # Log message $1 at DEBUG priority level
    # $1 = message to log
    requireArguments "${FUNCNAME[0]}" $# 1
    _log "$1" "D" 7 "${_boColorDebug}"
}

logError() {
    # Log message $1 at ERROR priority level
    # $1 = message to log
    requireArguments "${FUNCNAME[0]}" $# 1
    _log "$1" "E" 2 "${_boColorError}"
}

logGood() {
    # Log message $1 at GOOD priority level
    # $1 = message to log
    requireArguments "${FUNCNAME[0]}" $# 1
    _log "$1" "G" 5 "${_boColorGood}"
}

logInfo() {
    # Log message $1 at INFO priority level
    # $1 = message to log
    requireArguments "${FUNCNAME[0]}" $# 1
    _log "$1" "I" 4 "${_boColorInfo}"
}

logTrace() {
    # Log message $1 at TRACE priority level
    # $1 = message to log
    requireArguments "${FUNCNAME[0]}" $# 1
    _log "$1" "T" 6 "${_boColorTrace}"
}

logWarn() {
    # Log message $1 at WARN priority level
    # $1 = message to log
    requireArguments "${FUNCNAME[0]}" $# 1
    _log "$1" "W" 3 "${_boColorWarn}"
}

###################################################################################################
# Derived logging functions

logAction() {
    # Log message $1 about a script action
    # $1 = message
    requireArguments "${FUNCNAME[0]}" $# 1
    logInfo "$1"
}

logActivity() {
    # Log message $1 about a script activity
    # $1 = message
    requireArguments "${FUNCNAME[0]}" $# 1
    logInfo "$1..."
}

logArgument() {
    # Log argument with value $1, index $2, described as $3
    # $1 = argument value
    # $2 = argument positional index
    # $3 = description of that value
    requireArguments "${FUNCNAME[0]}" $# 3
    logTrace "$2 $3 = '$1'"
}

logCall() {
    # Log message about calling function $1
    # $1 = name of function being called
    requireArguments "${FUNCNAME[0]}" $# 1
    logTrace "Called $1"
}

logDone() {
    # Log message $1 about successfully completing a script activity
    # $1 = message
    requireArguments "${FUNCNAME[0]}" $# 1
    logGood "$1"
}

logUnavailable() {
    # Log message that command $1 is unavailable
    # $1 = command that is unavailable
    requireArguments "${FUNCNAME[0]}" $# 1
    logTrace "Skipping command, missing:  $1"
}

logValue() {
    # Log the value $1 described as $2
    # $1 = value to log
    # $2 = description of that value
    requireArguments "${FUNCNAME[0]}" $# 2
    logDebug "'$2' = '$1'"
}

logVariable() {
    # Log the name and value of variable $1
    # $1 = name of variable to log
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Name=$1

    requireVariable "${Name}"
    logValue "${!Name}" "${Name}"
}

###################################################################################################
# Call 'defined' all together for these, so that the replacement is (almost) atomic

definedStable "${BASH_SOURCE[0]-}" _log
definedStable "${BASH_SOURCE[0]-}" logAction
definedStable "${BASH_SOURCE[0]-}" logActivity
definedStable "${BASH_SOURCE[0]-}" logArgument
definedStable "${BASH_SOURCE[0]-}" logBad
definedStable "${BASH_SOURCE[0]-}" logCall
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
import core/requireVariable
import filesystem/requireCommand

# Exceptional case:  check for command but NOT inside heavily-called function '_log'
# where 'date' is actually used
# Note that this COULD allow '_log' to break under some circumstances
requireCommand date
