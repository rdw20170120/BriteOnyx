#!/usr/bin/env bash
# shellcheck disable=SC2034
# vim: set ft=bash:
set +o history
set -euo pipefail

echo "TRACE: Running ${BASH_SOURCE[0]-}" >&2

# Install source code
# tagged in a source-control repository
# by copying it
# into a local cache directory.
#
# This script is part of the BriteOnyx framework,
# but is designed for stand-alone use
# including, particularly, to install
# a copy of the BriteOnyx framework.
#
# However, it should be capable
# of installing tagged source
# from any Git repository.

###################################################################################################
# Configure
if [[ ! -v boInstallerHome ]]; then
    if [[ -v XDG_CACHE_HOME ]]; then
        boInstallerHome=${XDG_CACHE_HOME}/boInstaller
    else
        boInstallerHome=${HOME}/.cache/boInstaller
    fi
fi
echo "DEBUG: Using boInstallerHome = '${boInstallerHome}'" >&2

###################################################################################################

_install() {
    # Install source
    # with version tag $2
    # from repository at URL $3
    # into local directory $1
    local -r Dir=$1
    local -r Tag=$2
    local -r Url=$3

    # require command git
    # require command mkdir
    # require command mktemp
    # require command rm
    # require command tar

    # Create target directory
    [[ -d "${Dir}" ]] || mkdir -p "${Dir}"

    # Create a temporary directory
    # TODO: test this 'mktemp' call on various OSes
    local DirTmp
    # shellcheck disable=SC2154
    DirTmp=${ mktemp -d "${boInstallerHome}"/.XXXXXX;}
    local -r DirTmp
    mkdir -p "${DirTmp}"

    # Initialize empty working directory
    git \
        init \
        --quiet \
        "${DirTmp}"/repo

    # Fetch remote repository into temporary directory
    git \
        -C "${DirTmp}"/repo \
        fetch \
        --depth 1 \
        --quiet \
        "${Url}" \
        refs/tags/"${Tag}"

    # Extract repository as a simple copy via 'tar'
    git \
        -C "${DirTmp}"/repo \
        archive \
        --format=tar \
        FETCH_HEAD |
        tar \
            -x \
            --file - \
            --directory "${Dir}"

    # Remove write permissions, thereby making the copy readonly
    find "${Dir}" -exec chmod a-w {} \;

    # Remove temporary directory
    rm -fr "${DirTmp}"
}

_main() {
    if (($# != 3)); then
        echo 'ERROR: Requires name, tag, and URL arguments' >&2
        return 1
    fi
    local -r Name=$1
    local -r Tag=$2
    local -r Url=$3

    local -r Home=${boInstallerHome}/${Name}/${Tag}

    if [[ -d ${Home} ]]; then
        >&2 echo "INFO:  ${Name} ${Tag} already installed in directory '${Home}'"
    else
        >&2 echo "INFO:  Installing ${Name} ${Tag} into new directory '${Home}'"
        _install "${Home}" "${Tag}" "${Url}"
    fi

    declare -g boInstalledInto
    printf -v boInstalledInto '%s' "${Home}"
    export boInstalledInto
}

_main "$@"
