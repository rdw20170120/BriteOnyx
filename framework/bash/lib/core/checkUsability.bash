#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2120,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable checkUsability && return 0

# We are only checking shell usability here
# based on the settings of shell options
# for either interacting or scripting.
# We are NOT trying to address other aspects of shell usability.
#
# Only 'set -r' does not have a long option name,
# but it is covered by the 'shopt' option 'restricted_shell'.
# That reflects its very limited usability, anyway.
# Therefore we can ignore 'set' short options and
# focus only on 'set' and 'shopt' long options.
#
# For now, we do not concern ourselves with the overlap of 'set' and 'shopt' options.

_checkSetOption() {
    # Check status of 'set' long option $2 for shell usability mode $1
    # $1 = current shell usability mode ('interacting' or 'scripting')
    # $2 = 'set' long option name
    # $3 = desired interacting status ('on', 'off', or 'both')
    # $4 = desired scripting status ('on', 'off', or 'both')
    # $5 = 'set' short option name (optional, one character)
    requireArguments "${FUNCNAME[0]}" $# 4 5
    local -r Mode=$1
    local -r Long=$2
    local -r Interacting=$3
    local -r Scripting=$4
    # TODO: local -r Short=$5

    case "${Mode}" in
    'interacting')
        local -r Desired=${Interacting}
        ;;
    'scripting')
        local -r Desired=${Scripting}
        ;;
    *)
        abort "Shell usability mode '${Mode}' is unrecognized (NOT 'interacting' or 'scripting')"
        ;;
    esac
    case "${Desired}" in
    'both')
        _checkSetOptionAllowBoth "${Long}"
        ;;
    'off')
        _checkSetOptionPreferDisabled "${Long}"
        ;;
    'on')
        _checkSetOptionPreferEnabled "${Long}"
        ;;
    *)
        abort "Desired status '${Desired}' is unrecognized (NOT 'both', 'off', or 'on')"
        ;;
    esac
}

_checkSetOptionAllowBoth() {
    # Show status of 'set' option $1, allowing both enabled or disabled
    requireArguments "${FUNCNAME[0]}" $# 1

    [[ -o $1 ]] || logDebug "'set' option '$1' is disabled"
    [[ ! -o $1 ]] || logDebug "'set' option '$1' is enabled"
}

_checkSetOptionPreferDisabled() {
    # Show status of 'set' option $1, preferring that it be disabled
    requireArguments "${FUNCNAME[0]}" $# 1

    [[ -o $1 ]] || logDebug "'set' option '$1' is disabled"
    [[ ! -o $1 ]] || logWarn "'set' option '$1' is enabled, but we prefer disabled"
}

_checkSetOptionPreferEnabled() {
    # Show status of 'set' option $1, preferring that it be enabled
    requireArguments "${FUNCNAME[0]}" $# 1

    [[ -o $1 ]] || logWarn "'set' option '$1' is disabled, but we prefer enabled"
    [[ ! -o $1 ]] || logDebug "'set' option '$1' is enabled"
}

_checkShoptOption() {
    # Check status of 'shopt' option $2 for shell usability mode $1
    # $1 = current shell usability mode ('interacting' or 'scripting')
    # $2 = 'shopt' option name
    # $3 = desired interacting status ('on', 'off', or 'both')
    # $4 = desired scripting status ('on', 'off', or 'both')
    requireArguments "${FUNCNAME[0]}" $# 4
    local -r Mode=$1
    local -r Name=$2
    local -r Interacting=$3
    local -r Scripting=$4

    case "${Mode}" in
    'interacting')
        local -r Desired=${Interacting}
        ;;
    'scripting')
        local -r Desired=${Scripting}
        ;;
    *)
        abort "Shell usability mode '${Mode}' is unrecognized (NOT 'interacting' or 'scripting')"
        ;;
    esac
    case "${Desired}" in
    'both')
        _checkShoptOptionAllowBoth "${Name}"
        ;;
    'off')
        _checkShoptOptionPreferDisabled "${Name}"
        ;;
    'on')
        _checkShoptOptionPreferEnabled "${Name}"
        ;;
    *)
        abort "Desired status '${Desired}' is unrecognized (NOT 'both', 'off', or 'on')"
        ;;
    esac
}

_checkShoptOptionAllowBoth() {
    # Show status of 'shopt' option $1, allowing both enabled or disabled
    requireArguments "${FUNCNAME[0]}" $# 1

    if shopt -pq "$1"; then
        logDebug "'shopt' option '$1' is enabled"
    else
        logDebug "'shopt' option '$1' is disabled"
    fi
}

_checkShoptOptionPreferDisabled() {
    # Show status of 'shopt' option $1, preferring that it be disabled
    requireArguments "${FUNCNAME[0]}" $# 1

    if shopt -pq "$1"; then
        logWarn "'shopt' option '$1' is enabled, but we prefer disabled"
    else
        logDebug "'shopt' option '$1' is disabled"
    fi
}

_checkShoptOptionPreferEnabled() {
    # Show status of 'shopt' option $1, preferring that it be enabled
    requireArguments "${FUNCNAME[0]}" $# 1

    if shopt -pq "$1"; then
        logDebug "'shopt' option '$1' is enabled"
    else
        logWarn "'shopt' option '$1' is disabled, but we prefer enabled"
    fi
}

_checkUsability() {
    # Check shell usability
    # TODO: Check validity of 'set' long option names
    # $1 = shell usability mode
    requireArguments "${FUNCNAME[0]}" $# 1

    logActivity "Checking shell '$1' usability"

    _checkSetOption "$1" allexport off off a
    _checkSetOption "$1" braceexpand on on B
    _checkSetOption "$1" emacs both both
    _checkSetOption "$1" errexit off on e
    _checkSetOption "$1" errtrace off off E
    _checkSetOption "$1" functrace off off T
    _checkSetOption "$1" hashall on on h
    _checkSetOption "$1" histexpand off off H
    _checkSetOption "$1" history both both
    _checkSetOption "$1" ignoreeof off off
    _checkSetOption "$1" interactive-comments on on
    _checkSetOption "$1" keyword off off k
    _checkSetOption "$1" monitor both both m
    _checkSetOption "$1" noclobber off off C
    _checkSetOption "$1" noexec off off n
    _checkSetOption "$1" noglob off off f
    _checkSetOption "$1" nolog both both
    _checkSetOption "$1" notify both both b
    _checkSetOption "$1" nounset off on u
    _checkSetOption "$1" onecmd off off t
    _checkSetOption "$1" physical off off P
    _checkSetOption "$1" pipefail on on
    _checkSetOption "$1" posix off off
    _checkSetOption "$1" privileged off off p
    _checkSetOption "$1" verbose off both v
    _checkSetOption "$1" vi both both
    _checkSetOption "$1" xtrace off both x

    _checkShoptOption "$1" array_expand_once off off
    # Deprecated in favor of replacement 'array_expand_once'
    _checkShoptOption "$1" assoc_expand_once off off
    _checkShoptOption "$1" autocd off off
    _checkShoptOption "$1" bash_source_fullpath on on
    _checkShoptOption "$1" cdable_vars off off
    _checkShoptOption "$1" cdspell off off
    _checkShoptOption "$1" checkhash off off
    _checkShoptOption "$1" checkjobs on both
    _checkShoptOption "$1" checkwinsize on on
    _checkShoptOption "$1" cmdhist on on
    _checkShoptOption "$1" compat31 off off
    _checkShoptOption "$1" compat32 off off
    _checkShoptOption "$1" compat40 off off
    _checkShoptOption "$1" compat41 off off
    _checkShoptOption "$1" compat42 off off
    _checkShoptOption "$1" compat43 off off
    _checkShoptOption "$1" compat44 off off
    _checkShoptOption "$1" complete_fullquote on on
    _checkShoptOption "$1" direxpand off off
    _checkShoptOption "$1" dirspell off off
    _checkShoptOption "$1" dotglob on on
    _checkShoptOption "$1" execfail off off
    _checkShoptOption "$1" expand_aliases on on
    _checkShoptOption "$1" extdebug off off
    _checkShoptOption "$1" extglob on on
    _checkShoptOption "$1" extquote on on
    _checkShoptOption "$1" failglob on on
    _checkShoptOption "$1" force_fignore on on
    _checkShoptOption "$1" globasciiranges off off
    _checkShoptOption "$1" globskipdots on on
    _checkShoptOption "$1" globstar on on
    _checkShoptOption "$1" gnu_errfmt on on
    _checkShoptOption "$1" histappend on on
    _checkShoptOption "$1" histreedit off off
    _checkShoptOption "$1" histverify off off
    _checkShoptOption "$1" hostcomplete on on
    _checkShoptOption "$1" huponexit on on
    _checkShoptOption "$1" inherit_errexit on on
    _checkShoptOption "$1" interactive_comments on on
    _checkShoptOption "$1" lastpipe off off
    _checkShoptOption "$1" lithist off off
    _checkShoptOption "$1" localvar_inherit off off
    _checkShoptOption "$1" localvar_unset off off
    _checkShoptOption "$1" login_shell both both
    _checkShoptOption "$1" mailwarn off off
    _checkShoptOption "$1" no_empty_cmd_completion on on
    _checkShoptOption "$1" nocaseglob on off
    _checkShoptOption "$1" nocasematch off off
    _checkShoptOption "$1" noexpand_translation off off
    _checkShoptOption "$1" nullglob on on
    _checkShoptOption "$1" patsub_replacement on on
    _checkShoptOption "$1" progcomp on on
    _checkShoptOption "$1" progcomp_alias on on
    _checkShoptOption "$1" promptvars on on
    _checkShoptOption "$1" restricted_shell both both
    _checkShoptOption "$1" shift_verbose on on
    _checkShoptOption "$1" sourcepath off off
    _checkShoptOption "$1" varredir_close off off
    _checkShoptOption "$1" xpg_echo off off

    logDone "Checked shell '$1' usability"
}

checkInteractingUsability() {
    requireArguments "${FUNCNAME[0]}" $# 0
    _checkUsability 'interacting'
}

checkScriptingUsability() {
    requireArguments "${FUNCNAME[0]}" $# 0
    _checkUsability 'scripting'
}

definedStable "${BASH_SOURCE[0]-}" _checkSetOption
definedStable "${BASH_SOURCE[0]-}" _checkSetOptionAllowBoth
definedStable "${BASH_SOURCE[0]-}" _checkSetOptionPreferDisabled
definedStable "${BASH_SOURCE[0]-}" _checkSetOptionPreferEnabled
definedStable "${BASH_SOURCE[0]-}" _checkShoptOption
definedStable "${BASH_SOURCE[0]-}" _checkShoptOptionAllowBoth
definedStable "${BASH_SOURCE[0]-}" _checkShoptOptionPreferDisabled
definedStable "${BASH_SOURCE[0]-}" _checkShoptOptionPreferEnabled
definedStable "${BASH_SOURCE[0]-}" checkInteractingUsability
definedStable "${BASH_SOURCE[0]-}" checkScriptingUsability

# Dependencies:
import functionality
import logging
