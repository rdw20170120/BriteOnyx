#!/usr/bin/env bash
# shellcheck disable=SC2154
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"

# Dependencies:
import maybeCreateDirectoryTree

# Create private temporary directory to replace TMPDIR
# TODO: Consider adding session process id as a subdirectory
declare -grx boProjectDirTmp=${boProjectHome}/tmp
maybeCreateDirectoryTree "${boProjectDirTmp}"
declare -grx TMPDIR=${boProjectDirTmp}
