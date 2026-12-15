#!/usr/bin/env bash
# shellcheck disable=SC1090,SC2034
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
# Project path consists
# of project root 'bin' directory (absolute path)
# overridden by
# potential subproject 'bin' directories (relative path)
boProjectPath=./bin:${boProjectHome}/bin
declare -gr boProjectPath
import filesystem/maybeCreateDirectoryTree
declare -gr boProjectDirTmp=${boProjectHome}/tmp
maybeCreateDirectoryTree "${boProjectDirTmp}"
