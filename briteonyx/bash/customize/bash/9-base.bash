#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"

# Dependencies:
import requireVariable
requireVariable boProjectHome

alias reactivate='clear ; source ${boProjectHome}/activate_for_project.bash'

export HISTFILE=${boProjectHome}/.bash_history
