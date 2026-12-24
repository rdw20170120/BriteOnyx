export PKGX_DIR=${HOME}/.pkgx
if type pkgx &>/dev/null; then
    set +o nounset
    # TODO: Capture script, then `source` it
    eval "$(pkgx --quiet dev --shellcode)"
    set -o nounset
else
    logUnavailable pkgx
    if type curl &>/dev/null; then
        # Install pkgx
        # TODO: Capture script, then `source` it
        curl -fsS https://pkgx.sh | sh
    else
        logUnavailable curl
    fi
fi
