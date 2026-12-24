if [[ "${boOS}" = macOS ]]; then
    if type brew &>/dev/null; then
        case "${boARCH}" in
        arm64)
            # NOTE: Apple macOS running on Apple Silicon
            export HOMEBREW_PREFIX=/opt/homebrew
            ;;
        x86_64)
            # NOTE: Apple macOS running on Intel CPU
            export HOMEBREW_PREFIX=/usr/local
            ;;
        *)
            logBad "HOMEBREW_PREFIX is UNKNOWN for architecture '${boARCH}'"
            unset HOMEBREW_PREFIX
            ;;
        esac

        export boPathHomebrewBefore=${PATH}
        # TODO: Capture script, then `source` it
        eval "$(${HOMEBREW_PREFIX}/bin/brew shellenv)"
        export boPathHomebrewAfter=${PATH}
        export boPathHomebrew=${HOMEBREW_PREFIX}/bin:${HOMEBREW_PREFIX}/sbin
    else
        logUnavailable brew
    fi
else
    logWarn "Running on ${boOS} rather than 'macOS', so 'brew' is irrelevant"
fi
