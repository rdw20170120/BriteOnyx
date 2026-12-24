if [[ "${boOS}" = macOS ]]; then
    if [[ -v COLORTERM ]]; then
        # Activate color for `ls` output on Apple macOS
        export CLICOLOR=1
    fi
fi
