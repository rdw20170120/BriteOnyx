#!/usr/bin/env bash
# shellcheck disable=SC1090,SC2034,SC2154
# vim: set ft=bash:

echo "TRACE: Running ${BASH_SOURCE[0]-}" >&2

###################################################################################################
# Verify executing shell
if (("${BASH_VERSINFO[0]:-}" < 5)); then
    echo "ERROR: Aborting, written for Bash version 5.3.20, NOT '${BASH_VERSION}'" >&2
    return 1
fi
if [[ -v POSIXLY_CORRECT ]]; then
    echo "ERROR: Aborting, 'POSIXLY_CORRECT' is defined, NOT written for POSIX" >&2
    return 1
fi
if [[ -v boIsTesting ]]; then
    echo "DEBUG: '0'='${0}'" >&2
    echo "DEBUG: 'BASH'='${BASH:-}'" >&2
    echo "DEBUG: 'BASH_VERSION'='${BASH_VERSION:-}'" >&2
fi

###################################################################################################
# Set 'umask' early, before changing the file system
umask -S u=rwx,g=,o= >/dev/null

###################################################################################################
# Capture incoming environment (manually delete file to allow update)
[[ -e "${HOME}"/initial.env ]] || env | sort >"${HOME}"/initial.env

###################################################################################################
# NOTE: The 'bo' prefix means "BriteOnyx",
# and is intended as a namespace for the framework's variables
if [[ -v boNO ]]; then
    echo "WARN: Found boNO defined, BriteOnyx is explicitly disabled" >&2
    return 0
fi

###################################################################################################
# Manage execution tracing

define_tracing() {
    local -
    set +x
    # Define tools to manage execution tracing
    # Use 'set +x' to disable execution tracing
    # Use 'local -' to automatically undo 'set +x' upon exiting function
    # Obviously 'local -' is scoped to the function
    # These tools cannot be functions, since new functions would create new scope
    # Using 'alias'es allows working within the existing function scopes
    # Note that 'local -' affects options controlled by 'set' AND 'shopt'
    # Since 'local -' undoes ALL options, we need an alternative to 'no_trace'
    # Hence, 'untrace'/'retrace' exist for managing ONLY 'set +x'
    # Note that aliases are NOT exported, so they do NOT carry into a new session
    # Hence, this function redefines these 'alias'es, to be called when needed
    # See 'import.bash', which also calls this function

    shopt -s expand_aliases
    alias no_trace='local - ; set +x'
    alias retrace='${Retrace}'
    alias untrace='local -r Retrace=${ [[ "$-" == *x* ]] && { set +x; echo "set -x";};}'

    # NOTE: To disable (allow tracing anyway), uncomment these next three lines
    # alias no_trace=''
    # alias retrace=''
    # alias untrace=''
}
define_tracing

###################################################################################################
[[ -v boLogLevel ]] || declare -gix boLogLevel=6

_log() {
    no_trace
    if (("$1" <= "${boLogLevel}")); then
        echo "$2" >&2
    fi
}

_requireToBeExecuted() {
    no_trace
    # Require the calling script to be executed, NOT 'source'd
    # $1 = name of executable (e.g., from "$0")
    # $2 = pathname of calling script (e.g., from "${BASH_SOURCE[0]-}")
    local -r Executable=$1
    local -r Script=$2

    if [[ -z "${Script}" ]]; then
        abort "'BASH_SOURCE' is empty in script '${Executable}'"
    fi
    if [[ "${Script}" != "${Executable}" ]]; then
        abort "Cannot 'source', MUST execute script '${Executable}'"
    fi
}

_requireToBeSourced() {
    no_trace
    # Require the calling script to be 'source'd, NOT executed
    # $1 = name of executable (e.g., from "$0")
    # $2 = pathname of calling script (e.g., from "${BASH_SOURCE[0]-}")
    local -r Executable=$1
    local -r Script=$2

    if [[ "${Executable}" != bash ]]; then
        logTrace "Executable '$0' is NOT 'bash' in '${Script}'"
    fi
    if [[ -z "${Script}" ]]; then
        abort "'BASH_SOURCE' is empty in script '${Executable}'"
    fi
    if [[ "${Script}" == "${Executable}" ]]; then
        abort "Cannot execute, MUST 'source' script '${Executable}'"
    fi
}

abort() {
    no_trace
    # Abort, with message $1 and optional error/exit/status code $2
    # $1 = message to print
    # $2 = error/exit/status code
    local -r Message=$1
    if (($# == 2)); then
        local -ir Status=$2
    else
        local -ir Status=1
    fi
    # TODO: Test for codes too high?
    if ((${Status} == 0)); then
        logError "'abort' should NEVER be called with code '0'"
        exit 1
    elif ((${Status} < 0)); then
        logError "'abort' should NEVER be called with a code < 0"
        exit 1
    fi
    logError "Aborting (${Status}): ${Message}"
    exit "${Status}"
}

abortOnFail() {
    no_trace
    # Abort ONLY on failure of previous command
    # $1 = error/exit/status code of previous command (from $?)
    # $2 = message to print on fail (optional)
    # NOTE: Use 'abort' when it is unconditional
    if (($# < 1)) || ((2 < $#)); then
        abort "'${FUNCNAME[0]}' requires 1-2 argument(s) instead of $#"
    fi
    local -ir Status=$1
    if (($# == 2)); then
        local -r Message=$2
    else
        local -r Message='Last command failed'
    fi

    if ((${Status} != 0)); then
        abort "${Message}" ${Status}
    fi
}

configureShellOptionsForInteracting() {
    untrace

    # Keep these enabled at all times
    set -o pipefail
    shopt -s expand_aliases

    # NOTE: These are crucial to BriteOnyx design
    set +o errexit
    set +o nounset

    retrace
}

configureShellOptionsForScripting() {
    untrace

    # Keep these enabled at all times
    set -o pipefail
    shopt -s expand_aliases

    # NOTE: These are crucial to BriteOnyx design
    set -o errexit
    set -o nounset

    retrace
}

defined() {
    no_trace
    # Acknowledge that function $2 was defined in script $1
    # $1 = current script (from ${BASH_SOURCE[0]-})
    # $2 = name of function that was just defined
    local -r Script=$1
    local -r Function=$2
    local -r Flags=fx

    # shellcheck disable=SC2086
    declare -${Flags} ${Function} >/dev/null
    logTrace "Defined ('${Flags}') '${Function}' in '${Script}'"
}

definedStable() {
    no_trace
    # Acknowledge that function $2 was defined as "stable" in script $1
    # $1 = current script (from ${BASH_SOURCE[0]-})
    # $2 = name of function that was just defined
    local -r Script=$1
    local -r Function=$2
    local -r Flags=frx

    # shellcheck disable=SC2086
    declare -${Flags} ${Function} >/dev/null
    logTrace "Defined ('${Flags}') '${Function}' in '${Script}'"
}

executed() {
    untrace
    # NO: no_trace
    # Acknowledge that script was executed, verified from arguments
    # $1 = current executable (from $0)
    # $2 = current script name (from ${BASH_SOURCE[0]-})
    local -r Executable=$1
    local -r Script=$2

    _requireToBeExecuted "${Executable}" "${Script}"
    logTrace "Executed '${Script}'"
    configureShellOptionsForScripting
    retrace
}

functionIsStable() {
    no_trace
    # Return whether function $1 is stable,
    # according to BriteOnyx 'import' convention
    # $1 = function name
    local Function=$1

    # NOTE: A function is considered "stable" ONLY if it is defined AND 'readonly'
    # If a function is NOT 'readonly', then it may be replaced (unstable)
    # So stable replacements MUST 'declare' with at least the '-fr' flags
    # shellcheck disable=SC2086
    if declare -F | grep -w ${Function} >/dev/null; then
        if declare -Fr | grep -w ${Function} >/dev/null; then
            logTrace "Function '${Function}' is defined and stable"
            return 0
        else
            logTrace "Function '${Function}' is defined but NOT stable"
        fi
    else
        logTrace "Name '${Function}' is NOT recognized as a defined function"
    fi

    return 1
}

logDebug() { _log 7 "DEBUG: $1"; }
logError() { _log 3 "ERROR: $1"; }
logInfo() { _log 6 "INFO:  $1"; }
logTrace() { _log 8 "TRACE: $1"; }
logWarn() { _log 4 "WARN:  $1"; }

preprompt() {
    # Intended to be called from PROMPT_COMMAND

    # FIX: This does not work, how do I capture last exit status (if possible)?
    # declare -gi boPromptLastExit=$?

    # Write command history to the file
    history -w

    # TODO: Consider choosing colors based on whether user is effectively root
    local Preprompt
    Preprompt+="${boPromptControlPrefix}"
    # FIX: Preprompt+="(${boPromptLastExit}) "
    Preprompt+="${boUser:-UNKNOWN}"
    Preprompt+='@'
    Preprompt+="${boHostName:-UNKNOWN}"
    Preprompt+=': '
    Preprompt+="${PWD}"
    Preprompt+="${boPromptControlSuffix}"
    echo "${Preprompt}"
}

reportShellOptions() {
    no_trace
    logDebug "'set' enabled short options: \$-='$-'"
    logDebug "'set' enabled long options: SHELLOPTS='${SHELLOPTS}'"
    # shellcheck disable=SC2312
    logDebug "'shopt' enabled options:\n${ shopt -p | grep -F 's ';}"
}

requireFile() {
    no_trace
    # Require file $1
    # $1 = pathname that is required to be a file
    local Pathname=$1

    # Pathname=${ absolute "${Pathname}";}
    requirePathname "${Pathname}"
    [[ -f "${Pathname}" ]] || abort "Missing file '${Pathname}'"
}

requirePathname() {
    no_trace
    # Require pathname $1
    # $1 = pathname that is required to exist
    local Pathname=$1

    # Pathname=${ absolute "${Pathname}";}
    [[ -e "${Pathname}" ]] || abort "Missing pathname '${Pathname}'"
}

requireScript() {
    no_trace
    # Require script $1, invocable via 'source'
    # $1 = pathname that is required to be a readable script file
    local Pathname=$1

    # Pathname=${ absolute "${Pathname}";}
    requireFile "${Pathname}"
    [[ -r "${Pathname}" ]] || abort "Unreadable file '${Pathname}'"
}

sourceRequiredScript() {
    # NO: no_trace
    # 'source' required script $1, with remaining arguments
    # $1 = script pathname
    local Script=$1
    shift 1

    configureShellOptionsForScripting
    # Script=${ absolute "${Script}";}
    requireScript "${Script}"
    logTrace "Sourcing script '${Script}'"
    source "${Script}" "$@"
}

sourced() {
    untrace
    # NO: no_trace
    # Acknowledge that script was sourced, verified from arguments
    # $1 = current executable (from $0)
    # $2 = current script name (from ${BASH_SOURCE[0]-})
    local -r Executable=$1
    local Script=$2

    # Script=${ absolute "${Script}";}
    _requireToBeSourced "${Executable}" "${Script}"
    logTrace "Sourced  script '${Script}'"
    configureShellOptionsForScripting
    retrace
}

###################################################################################################
# Define these functions, but do NOT declare them stable
defined "${BASH_SOURCE[0]-}" _log
defined "${BASH_SOURCE[0]-}" _requireToBeExecuted
defined "${BASH_SOURCE[0]-}" _requireToBeSourced
defined "${BASH_SOURCE[0]-}" abort
defined "${BASH_SOURCE[0]-}" abortOnFail
defined "${BASH_SOURCE[0]-}" configureShellOptionsForInteracting
defined "${BASH_SOURCE[0]-}" configureShellOptionsForScripting
defined "${BASH_SOURCE[0]-}" define_tracing
defined "${BASH_SOURCE[0]-}" defined
defined "${BASH_SOURCE[0]-}" definedStable
defined "${BASH_SOURCE[0]-}" executed
defined "${BASH_SOURCE[0]-}" functionIsStable
defined "${BASH_SOURCE[0]-}" logDebug
defined "${BASH_SOURCE[0]-}" logError
defined "${BASH_SOURCE[0]-}" logInfo
defined "${BASH_SOURCE[0]-}" logTrace
defined "${BASH_SOURCE[0]-}" logWarn
defined "${BASH_SOURCE[0]-}" preprompt
defined "${BASH_SOURCE[0]-}" reportShellOptions
defined "${BASH_SOURCE[0]-}" requireFile
defined "${BASH_SOURCE[0]-}" requirePathname
defined "${BASH_SOURCE[0]-}" requireScript
defined "${BASH_SOURCE[0]-}" sourceRequiredScript
defined "${BASH_SOURCE[0]-}" sourced
