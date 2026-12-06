#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]}"
requireBriteOnyx
logActivity 'Activating BriteOnyx framework'

# FIX: Remove after BriteOnyx redesign
# shellcheck disable=SC2034
declare -g boLogLevel=7

# shellcheck disable=SC2154
sourceRequiredScript "${boFramework}"/bash/bootstrap.bash
import core
import logging

boFrameworkPath=${boFramework}/bin
# shellcheck disable=SC2034
declare -gr boFrameworkPath

###################################################################################################
# Export and freeze reference to BriteOnyx framework for this Bash session
declare -grx boFramework
assembleAll

logDone "BriteOnyx successfully activated for framework ${boFramework}"
