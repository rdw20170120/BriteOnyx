#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
# NO: logActivity "Activating BriteOnyx in framework '${boFramework}'"

export boHome
export boFramework
export boFrameworkPath=${boFramework}/bin

[[ -v boProjectHome ]] && export boProjectHome

sourceRequiredScript "${boFramework}"/bash/import.bash
import logging
import core
import configureManpath
import configureXdg
import configurePath

logDone "Activated BriteOnyx in framework '${boFramework}'"
