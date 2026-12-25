#!/usr/bin/env bash
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable configureShellOptionsForInteracting && return 0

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
# TODO: Change an option only when it must be (avoid no-ops)
# TODO: Refactor for better design ('is' functions, etc.)

_applyOption() {
    # NO: no_trace
    # Check status of 'set' long option $2 for shell usability mode $1
    # $1 = shell usability mode ('interacting' or 'scripting')
    # $2 = target function prefix ('_check' or '_configure')
    # $3 = target shell option kind ('Set' or 'Shopt')
    # $4 = option long name
    # $5 = desired interacting status ('on', 'off', or 'both')
    # $6 = desired scripting status ('on', 'off', or 'both')
    # $7 = option short name (optional, one character)
    if (($# < 6)) || ((7 < $#)); then
        abort "'${FUNCNAME[0]}' requires 6-7 argument(s) instead of $#"
    fi
    local -r Mode=$1
    local -r Prefix=$2
    local -r Kind=$3
    local -r Long=$4
    local -r Interacting=$5
    local -r Scripting=$6
    # TODO: local -r Short=$7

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
        # shellcheck disable=SC2086
        ${Prefix}${Kind}OptionAllowBoth "${Long}"
        ;;
    'off')
        # shellcheck disable=SC2086
        ${Prefix}${Kind}OptionPreferDisabled "${Long}"
        ;;
    'on')
        # shellcheck disable=SC2086
        ${Prefix}${Kind}OptionPreferEnabled "${Long}"
        ;;
    *)
        abort "Desired status '${Desired}' is unrecognized (NOT 'both', 'off', or 'on')"
        ;;
    esac
}

_applySetOptionPreferences() {
    # NO: no_trace
    # $1 = shell usability mode
    # $2 = target function prefix ('_check' or '_configure')
    if (($# != 2)); then
        abort "'${FUNCNAME[0]}' requires 2 arguments instead of $#"
    fi

    local -r Set="_applyOption $1 $2 Set"
    # shellcheck disable=SC2086
    {
        # ${Set} LONG_NAME INTERACTIVE_STATUS SCRIPTING_STATUS [SHORT_NAME]
        ${Set} allexport off off a
        ${Set} braceexpand on on B
        ${Set} emacs off off
        ${Set} errexit off on e
        ${Set} errtrace off off E
        ${Set} functrace off off T
        ${Set} hashall on on h
        ${Set} histexpand off off H
        ${Set} history on off
        ${Set} ignoreeof off off
        ${Set} interactive-comments on both
        ${Set} keyword off off k
        ${Set} monitor both both m
        ${Set} noclobber off off C
        ${Set} noexec off off n
        ${Set} noglob off off f
        ${Set} nolog both both
        ${Set} notify both both b
        ${Set} nounset off on u
        ${Set} onecmd off off t
        ${Set} physical off off P
        ${Set} pipefail on on
        ${Set} posix off off
        ${Set} privileged off off p
        ${Set} verbose off both v
        ${Set} vi on on
        ${Set} xtrace off both x
    }
}

_applyShoptOptionPreferences() {
    # NO: no_trace
    # $1 = shell usability mode
    # $2 = target function prefix ('_check' or '_configure')
    if (($# != 2)); then
        abort "'${FUNCNAME[0]}' requires 2 arguments instead of $#"
    fi

    local -r Shopt="_applyOption $1 $2 Shopt"
    # shellcheck disable=SC2086
    {
        # ${Shopt} LONG_NAME INTERACTIVE_STATUS SCRIPTING_STATUS
        ${Shopt} array_expand_once off off
        # Deprecated in favor of replacement 'array_expand_once'
        ${Shopt} assoc_expand_once off off
        ${Shopt} autocd off off
        ${Shopt} bash_source_fullpath on on
        ${Shopt} cdable_vars off off
        ${Shopt} cdspell off off
        ${Shopt} checkhash both both
        ${Shopt} checkjobs on both
        ${Shopt} checkwinsize on on
        ${Shopt} cmdhist on on
        ${Shopt} compat31 off off
        ${Shopt} compat32 off off
        ${Shopt} compat40 off off
        ${Shopt} compat41 off off
        ${Shopt} compat42 off off
        ${Shopt} compat43 off off
        ${Shopt} compat44 off off
        ${Shopt} complete_fullquote on on
        ${Shopt} direxpand off off
        ${Shopt} dirspell off off
        ${Shopt} dotglob on on
        ${Shopt} execfail off off
        ${Shopt} expand_aliases on on
        ${Shopt} extdebug off off
        ${Shopt} extglob on on
        ${Shopt} extquote on on
        ${Shopt} failglob on on
        ${Shopt} force_fignore on on
        ${Shopt} globasciiranges off off
        ${Shopt} globskipdots on on
        ${Shopt} globstar on on
        ${Shopt} gnu_errfmt on on
        ${Shopt} histappend off off
        ${Shopt} histreedit off off
        ${Shopt} histverify off off
        ${Shopt} hostcomplete on on
        ${Shopt} huponexit on on
        ${Shopt} inherit_errexit on on
        ${Shopt} interactive_comments on both
        ${Shopt} lastpipe off off
        ${Shopt} lithist off off
        ${Shopt} localvar_inherit off off
        ${Shopt} localvar_unset off off
        ${Shopt} login_shell both both
        ${Shopt} mailwarn off off
        ${Shopt} no_empty_cmd_completion on on
        ${Shopt} nocaseglob on off
        ${Shopt} nocasematch off off
        ${Shopt} noexpand_translation off off
        ${Shopt} nullglob on on
        ${Shopt} patsub_replacement on on
        ${Shopt} progcomp on on
        ${Shopt} progcomp_alias on on
        ${Shopt} promptvars on on
        ${Shopt} restricted_shell both both
        ${Shopt} shift_verbose on on
        ${Shopt} sourcepath off off
        ${Shopt} varredir_close off off
        ${Shopt} xpg_echo on on
    }
}

_checkSetOptionAllowBoth() {
    no_trace
    # Check status of 'set' option $1, allowing both enabled or disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    [[ -o $1 ]] || logDebug "'set' option '$1' is disabled"
    [[ ! -o $1 ]] || logDebug "'set' option '$1' is enabled"
}

_checkSetOptionPreferDisabled() {
    no_trace
    # Check status of 'set' option $1, preferring that it be disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    [[ -o $1 ]] || logDebug "'set' option '$1' is disabled"
    [[ ! -o $1 ]] || logWarn "'set' option '$1' is enabled, but we prefer disabled"
}

_checkSetOptionPreferEnabled() {
    no_trace
    # Check status of 'set' option $1, preferring that it be enabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    [[ -o $1 ]] || logWarn "'set' option '$1' is disabled, but we prefer enabled"
    [[ ! -o $1 ]] || logDebug "'set' option '$1' is enabled"
}

_checkShellOptions() {
    no_trace
    # Check shell usability
    # $1 = shell usability mode
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    _applySetOptionPreferences "$1" _check
    _applyShoptOptionPreferences "$1" _check
}

_checkShoptOptionAllowBoth() {
    no_trace
    # Check status of 'shopt' option $1, allowing both enabled or disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    if shopt -pq "$1"; then
        logDebug "'shopt' option '$1' is enabled"
    else
        logDebug "'shopt' option '$1' is disabled"
    fi
}

_checkShoptOptionPreferDisabled() {
    no_trace
    # Check status of 'shopt' option $1, preferring that it be disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    if shopt -pq "$1"; then
        logWarn "'shopt' option '$1' is enabled, but we prefer disabled"
    else
        logDebug "'shopt' option '$1' is disabled"
    fi
}

_checkShoptOptionPreferEnabled() {
    no_trace
    # Check status of 'shopt' option $1, preferring that it be enabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    if shopt -pq "$1"; then
        logDebug "'shopt' option '$1' is enabled"
    else
        logWarn "'shopt' option '$1' is disabled, but we prefer enabled"
    fi
}

_configureSetOptionAllowBoth() {
    # NO: no_trace
    # Configure status of 'set' option $1, allowing both enabled or disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    # Nothing to do, since either enabled or disabled is acceptable
}

_configureSetOptionPreferDisabled() {
    # NO: no_trace
    # Configure status of 'set' option $1, preferring that it be disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    set +o "$1"
}

_configureSetOptionPreferEnabled() {
    # NO: no_trace
    # Configure status of 'set' option $1, preferring that it be enabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    set -o "$1"
}

_configureShellOptions() {
    # NO: no_trace
    # Configure shell options
    # $1 = shell usability mode
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    _applySetOptionPreferences "$1" _configure
    _applyShoptOptionPreferences "$1" _configure
}

_configureShoptOptionAllowBoth() {
    no_trace
    # Configure status of 'shopt' option $1, allowing both enabled or disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    # Nothing to do, since either enabled or disabled is acceptable
}

_configureShoptOptionPreferDisabled() {
    # NO: no_trace
    # Configure status of 'shopt' option $1, preferring that it be disabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    shopt -u "$1"
}

_configureShoptOptionPreferEnabled() {
    # NO: no_trace
    # Configure status of 'shopt' option $1, preferring that it be enabled
    if (($# != 1)); then
        abort "'${FUNCNAME[0]}' requires 1 argument instead of $#"
    fi

    shopt -s "$1"
}

checkShellOptionsForInteracting() {
    no_trace
    if (($# != 0)); then
        abort "'${FUNCNAME[0]}' requires 0 arguments instead of $#"
    fi

    _checkShellOptions 'interacting'
}

checkShellOptionsForScripting() {
    no_trace
    if (($# != 0)); then
        abort "'${FUNCNAME[0]}' requires 0 arguments instead of $#"
    fi

    _checkShellOptions 'scripting'
}

configureShellOptionsForInteracting() {
    untrace
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 0
    if (($# != 0)); then
        abort "'${FUNCNAME[0]}' requires 0 arguments instead of $#"
    fi

    _configureShellOptions 'interacting'
    retrace
}

configureShellOptionsForScripting() {
    untrace
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 0
    if (($# != 0)); then
        abort "'${FUNCNAME[0]}' requires 0 arguments instead of $#"
    fi

    _configureShellOptions 'scripting'
    retrace
}

definedStable "${BASH_SOURCE[0]-}" _applyOption
definedStable "${BASH_SOURCE[0]-}" _applySetOptionPreferences
definedStable "${BASH_SOURCE[0]-}" _applyShoptOptionPreferences
definedStable "${BASH_SOURCE[0]-}" _checkSetOptionAllowBoth
definedStable "${BASH_SOURCE[0]-}" _checkSetOptionPreferDisabled
definedStable "${BASH_SOURCE[0]-}" _checkSetOptionPreferEnabled
definedStable "${BASH_SOURCE[0]-}" _checkShellOptions
definedStable "${BASH_SOURCE[0]-}" _checkShoptOptionAllowBoth
definedStable "${BASH_SOURCE[0]-}" _checkShoptOptionPreferDisabled
definedStable "${BASH_SOURCE[0]-}" _checkShoptOptionPreferEnabled
definedStable "${BASH_SOURCE[0]-}" _configureSetOptionAllowBoth
definedStable "${BASH_SOURCE[0]-}" _configureSetOptionPreferDisabled
definedStable "${BASH_SOURCE[0]-}" _configureSetOptionPreferEnabled
definedStable "${BASH_SOURCE[0]-}" _configureShellOptions
definedStable "${BASH_SOURCE[0]-}" _configureShoptOptionAllowBoth
definedStable "${BASH_SOURCE[0]-}" _configureShoptOptionPreferDisabled
definedStable "${BASH_SOURCE[0]-}" _configureShoptOptionPreferEnabled
definedStable "${BASH_SOURCE[0]-}" checkShellOptionsForInteracting
definedStable "${BASH_SOURCE[0]-}" checkShellOptionsForScripting
definedStable "${BASH_SOURCE[0]-}" configureShellOptionsForInteracting
definedStable "${BASH_SOURCE[0]-}" configureShellOptionsForScripting

# Dependencies:
import core
import functionality
import logging
