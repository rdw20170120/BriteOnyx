#!/usr/bin/env bash
# shellcheck disable=SC2034,SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
sourceOptionalScript "${XDG_CONFIG_HOME}"/briteonyx/bash/customize.bash

logActivity "Customizing BriteOnyx in project '${boProjectHome}'"

# Project path consists of
# project root 'bin' directory (absolute path)
# overridden by
# potential subproject 'bin' directories (relative path)
declare -grx boProjectPath=./bin:${boProjectHome}/bin

customize "${BASH_SOURCE[0]-}" TMPDIR
customize "${BASH_SOURCE[0]-}" bash

logDone "Customized BriteOnyx in project '${boProjectHome}'"
