#!/usr/bin/env bash
# vim: set ft=bash:

sourced "$0" "${BASH_SOURCE[0]-}"
requireBriteOnyx

functionIsStable assembleXdg && return 0

# shellcheck disable=SC2120
assembleXdg() {
    # Assemble XDG environment variables
    requireArguments "${FUNCNAME[0]}" $# 0

    # Apply XDG standard defaults to make them explicit
    # REF: https://specifications.freedesktop.org/basedir/latest/
    # SEE: https://linuxdork.com/blog/xdg-base-directories-explained/
    # NOTE: all these environment variables should contain ONLY absolute paths,
    # relative paths are considered invalid and should be ignored

    # TODO: Leverage XDG standard to relocate history files, etc.
    # TODO: Test for absolute paths
    # TODO: Refactor a helper function to make these into one-liners

    # These are intended to be system-wide

    boXdgDirsConfig=${boXdgDirsConfig:-/etc/xdg}
    declare -g boXdgDirsConfig
    XDG_CONFIG_DIRS=${XDG_CONFIG_DIRS:-${boXdgDirsConfig}}
    declare -gx XDG_CONFIG_DIRS

    boXdgDirsData=${boXdgDirsData:-/usr/local/share:/usr/share}
    declare -g boXdgDirsData
    XDG_DATA_DIRS=${XDG_DATA_DIRS:-${boXdgDirsData}}
    declare -gx XDG_DATA_DIRS

    # These are intended to be user-specific

    boXdgHomeBin=${boXdgHomeBin:-${HOME}/.local/bin}
    declare -g boXdgHomeBin
    # Not named in the official standard, but named by convention elsewhere
    XDG_BIN_HOME=${XDG_BIN_HOME:-${boXdgHomeBin}}
    declare -gx XDG_BIN_HOME

    boXdgHomeCache=${boXdgHomeCache:-${HOME}/.cache}
    declare -g boXdgHomeCache
    XDG_CACHE_HOME=${XDG_CACHE_HOME:-${boXdgHomeCache}}
    declare -gx XDG_CACHE_HOME

    boXdgHomeConfig=${boXdgHomeConfig:-${HOME}/.config}
    declare -g boXdgHomeConfig
    XDG_CONFIG_HOME=${XDG_CONFIG_HOME:-${boXdgHomeConfig}}
    declare -gx XDG_CONFIG_HOME

    boXdgHomeData=${boXdgHomeData:-${HOME}/.local/share}
    declare -g boXdgHomeData
    XDG_DATA_HOME=${XDG_DATA_HOME:-${boXdgHomeData}}
    declare -gx XDG_DATA_HOME

    boXdgHomeState=${boXdgHomeState:-${HOME}/.local/state}
    declare -g boXdgHomeState
    XDG_STATE_HOME=${XDG_STATE_HOME:-${boXdgHomeState}}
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

    return 0
}
definedStable "${BASH_SOURCE[0]-}" assembleXdg

# Dependencies:
# NONE
