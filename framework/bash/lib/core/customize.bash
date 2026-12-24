#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable customize && return 0

customize() {
    # NO: no_trace
    # Customize for name $1, typically a command
    # $1 = current script (from ${BASH_SOURCE[0]-})
    # $2 = name for which to customize
    local -r Script=$1
    local -r Name=$2
    local -r Prefix=boCustomized_
    local -r Variable=${Prefix}${Name}

    # declare -p | grep ${Prefix}

    [[ -v ${Variable} ]] && {
        # TODO: logTrace "Already customized for '${Name}', skipping"
        logDebug "Already customized for '${Name}', skipping"
        return 0
    }

    local Dir
    if [[ ! -v DirCustomize ]]; then
        Dir=${ parentOf "${Script}";}
        Dir=${ absolute "${Dir}"/customize;}
        if [[ ! -d "${Dir}" ]]; then
            logWarn "NOT customizing, missing directory '${Dir}'"
            return 0
        fi
        local -r DirCustomize=${Dir}
    fi
    Dir="${DirCustomize}"/"${Name}"
    if [[ ! -d "${Dir}" ]]; then
        logWarn "NOT customizing, missing directory '${Dir}'"
        return 0
    fi

    logDebug "Customizing for '${Name}' in directory '${Dir}'"
    # shellcheck disable=SC2086
    {
        local -r F=${Dir}/ # front
        local -r B=.bash   # back

        local -r A=${boHostArch}     # architecture
        local -r H=${boHostName}     # host
        local -r O=${boOsName}       # OS
        local -r T=${boTerminalName} # terminal
        local -r U=${boUser}         # user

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
    logDebug "Customized for '${Name}'"

    # shellcheck disable=SC2086
    declare -gr ${Variable}=defined
}

definedStable "${BASH_SOURCE[0]-}" customize

# Dependencies:
import absolute
import core
import logging
import parentOf
