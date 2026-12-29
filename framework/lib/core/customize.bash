#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable customize && return 0

# NOTE: Since customization is optional, we do not throw errors if it is missing

_maybeCustomize() {
    # Maybe customize for name $1 in directory $2
    # $1 = name for which to customize
    # $2 = directory that may contain customization scripts for that name
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 2
    local -r Name=$1
    local -r Dir=$2

    if [[ ! -d "${Dir}" ]]; then
        logWarn "NOT customizing, missing directory '${Dir}'"
        return 0
    fi
    logDebug "Customizing for '${Name}' in directory '${Dir}'"
    # shellcheck disable=SC2086
    {
        local -r F=${Dir}/ # front
        local -r B=.bash   # back

        local -r A=${boSystemHostArch}
        local -r H=${boSystemHostName}
        local -r O=${boSystemOsName}
        local -r T=${boTerminalName}
        local -r U=${boSystemUser}

        # This 'Candidate' variable
        # (along with 'Dir')
        # can be used by customization scripts
        # as a prefix for saving files
        # that could be candidates for future customization,
        # such as the scripts that are often provided by various tools.
        local -r Candidate=CANDIDATE-${A}-${H}-${O}-${T}-${U}

        # Attempt multiple combinations, assuming that later scripts (may) override earlier ones
        # The digit prefixes remind the user of the loading order (so keep them in order)
        # Left 2-3 for additional combinations as they may arise
        _maybeSource ${F}0-${A}-${H}-${O}-${T}-${U}${B} || true
        _maybeSource ${F}1-${A}-${O}${B} || true
        _maybeSource ${F}4-${A}${B} || true
        _maybeSource ${F}5-${H}${B} || true
        _maybeSource ${F}6-${O}${B} || true
        _maybeSource ${F}7-${T}${B} || true
        _maybeSource ${F}8-${U}${B} || true
        _maybeSource ${F}9-base${B} || true
    }
}

customize() {
    # NO: no_trace
    # Customize for name $1, typically a command
    # $1 = name for which to customize
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r Name=$1
    local -r Prefix=boCustomized_
    local -r Variable=${Prefix}${Name}

    [[ -v ${Variable} ]] && {
        logDebug "Already customized for '${Name}', skipping"
        return 0
    }

    local -r Sub=briteonyx/component/"${Name}"
    _maybeCustomize "${Name}" "${XDG_CONFIG_HOME}"/"${Sub}"
    [[ -v boProjectHome ]] && _maybeCustomize "${Name}" "${boProjectHome}"/"${Sub}"

    # shellcheck disable=SC2086
    {
        # Note that we MUST NOT 'export' this variable,
        # because 'alias'es are NOT 'export'ed
        # and so this variable MUST NOT be 'export'ed either
        declare -g ${Variable}=defined
        readonly ${Variable}
    }
    logDebug "Customized for '${Name}'"
}

definedStable "${BASH_SOURCE[0]-}" _maybeCustomize
definedStable "${BASH_SOURCE[0]-}" customize

# Dependencies:
import core
import functionality
import logging
