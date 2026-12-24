###################################################################################################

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
