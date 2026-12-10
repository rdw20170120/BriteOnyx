#!/usr/bin/env bash
# shellcheck disable=SC1090,SC2034,SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

# Project path consists
# of project root 'bin' directory (absolute path)
# overridden by
# potential subproject 'bin' directories (relative path)
boProjectPath=./bin:${boProjectHome}/bin
declare -gr boProjectPath

assembleAll

import filesystem/maybeCreateDirectoryTree
declare -gr boProjectDirTmp=${boProjectHome}/tmp
maybeCreateDirectoryTree "${boProjectDirTmp}"

###################################################################################################
# Test a replacement definition
execute2() {
    # Execute command-with-arguments $@, with error handling
    requireArguments "${FUNCNAME[0]}" $# 1 -1

    logTrace "Executing: $*"
    set -o verbose
    set -o xtrace

    echo 'nonarray with quotes' "$*"
    # shellcheck disable=SC2048,SC2068,SC2086
    echo 'nonarray without quotes' $*
    echo 'array with quotes' "$@"
    # shellcheck disable=SC2068
    echo 'array without quotes' $@

    # shellcheck disable=SC2048,SC2068
    $* || abortOnFail $? "from: $*"

    return 0
}
