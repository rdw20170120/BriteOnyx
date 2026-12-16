#!/usr/bin/env bash
# shellcheck disable=SC2004,SC2120,SC2154
# vim: set ft=bash:
set -euo pipefail

sourced "$0" "${BASH_SOURCE[0]-}"
functionIsStable configureXdg && return 0

configureXdg() {
    # no_tracing
    # Configure XDG environment variables
    called "${FUNCNAME[0]}" "$@"
    requireArguments "${FUNCNAME[0]}" $# 0

    # Apply XDG standard defaults to make them explicit
    # REF: https://specifications.freedesktop.org/basedir/latest/
    # SEE: https://linuxdork.com/blog/xdg-base-directories-explained/
    # NOTE: all these environment variables should contain ONLY absolute paths,
    # relative paths are considered invalid and should be ignored

    # TODO: Test for absolute paths

    # These are intended to be system-wide

    XDG_CONFIG_DIRS=${XDG_CONFIG_DIRS:-/etc/xdg}
    declare -gx XDG_CONFIG_DIRS

    XDG_DATA_DIRS=${XDG_DATA_DIRS:-/usr/local/share:/usr/share}
    declare -gx XDG_DATA_DIRS

    # These are intended to be user-specific

    # Not named in the official standard, but named by convention elsewhere
    XDG_BIN_HOME=${XDG_BIN_HOME:-${HOME}/.local/bin}
    declare -gx XDG_BIN_HOME

    XDG_CACHE_HOME=${XDG_CACHE_HOME:-${HOME}/.cache}
    declare -gx XDG_CACHE_HOME

    XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-${HOME}/.config}
    declare -gx XDG_CONFIG_HOME

    XDG_DATA_HOME=${XDG_DATA_HOME:-${HOME}/.local/share}
    declare -gx XDG_DATA_HOME

    XDG_STATE_HOME=${XDG_STATE_HOME:-${HOME}/.local/state}
    declare -gx XDG_STATE_HOME

    # NOTE: XDG_RUNTIME_DIR (too complicated?)

    # Apparently Apple macOS has its own "rendition" of this standard,
    # which it seems is not really used and should be avoided
    # REF: https://gist.github.com/roalcantara/107ba66dfa3b9d023ac9329e639bc58c
    #
    # It references these other variables:
    # XDG_DESKTOP_DIR
    # XDG_DOCUMENTS_DIR
    # XDG_DOWNLOAD_DIR
    # XDG_MUSIC_DIR
    # XDG_PICTURES_DIR
    # XDG_PUBLICSHARE_DIR
    # XDG_TEMPLATES_DIR
    # XDG_VIDEOS_DIR
}

definedStable "${BASH_SOURCE[0]-}" configureXdg

# Dependencies:
import functionality
import logging

configureXdg
