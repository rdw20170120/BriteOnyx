###################################################################################################
# Verify executing shell
if [[ -v boIsDebugging ]]; then
    >&2 echo "DEBUG: '0'='${0}'"
    >&2 echo "DEBUG: 'BASH'='${BASH:-}'"
    >&2 echo "DEBUG: 'BASH_VERSION'='${BASH_VERSION:-}'"
    >&2 echo "DEBUG: 'POSIXLY_CORRECT'='${POSIXLY_CORRECT:-}'"
fi
if (("${BASH_VERSINFO[0]:-}" < 5)); then
    >&2 echo "ERROR: Aborting, written for Bash version 5.3.20, NOT '${BASH_VERSION}'"
    exit 1
fi
if [[ "${POSIXLY_CORRECT:-}" == 'y' ]]; then
    >&2 echo "ERROR: Aborting, POSIXLY_CORRECT='y', NOT written for POSIX"
    exit 1
fi

###################################################################################################

absolute() {
    # Return absolute pathname of file system entry $1
    # $1 = full pathname of executing script (e.g., from "${BASH_SOURCE[0]-}")
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Pathname=$1

    if [[ -d "${_Pathname}" ]]; then
        _Result=${_Pathname}
        if cd -- "${_Result}"; then
            _Result=$(pwd -P)
        else
            fail 1 "Could not 'cd' to '${_Result}'"
        fi
    else
        _Result=${_Pathname}
        _Result=$(dirname -- "${_Result}")
        if cd -- "${_Result}"; then
            _Result=$(pwd -P)
            _Result=${_Result}/$(basename -- "${_Pathname}")
        else
            fail 1 "Could not 'cd' to '${_Result}'"
        fi
    fi

    echo "${_Result}"
}

baseOf() {
    # Return base of pathname $1
    # $1 = pathname of a file system entry
    requireArguments "${FUNCNAME[0]}" $# 1
    local _Result=$1

    _Result=$(basename -- "${_Result}")

    echo "${_Result}"
}

dirOf() {
    # Return directory of pathname $1, self if it is a directory
    # $1 = pathname of a file system entry
    requireArguments "${FUNCNAME[0]}" $# 1
    local _Result=$1

    if [[ ! -d "${_Result}" ]]; then
        _Result=$(dirname -- "${_Result}")
    fi
    _Result=$(absolute "${_Result}")

    echo "${_Result}"
}

installBriteOnyx() {
    # Install BriteOnyx framework tagged $1
    # $1 = tag (version) to install
    requireArguments "${FUNCNAME[0]}" $# 1
    local -r _Tag=$1

    sourceRequiredScript "${XDG_CONFIG_HOME}"/briteonyx/bash/install-source.bash \
        BriteOnyx "${_Tag}" \
        https://github.com/rdw20170120/BriteOnyx.git
    # shellcheck disable=SC2154
    requireDirectory "${boInstalledInto}"
    declare -g boFramework=${boInstalledInto}/framework
    # shellcheck disable=SC2034
    declare -g boVersion=${_Tag}
    requireBriteOnyx
}

parentOf() {
    # Return parent directory of pathname $1
    # $1 = pathname of a file system entry
    requireArguments "${FUNCNAME[0]}" $# 1
    local _Result=$1

    _Result=$(dirname -- "${_Result}")
    _Result=$(absolute "${_Result}")

    echo "${_Result}"
}
