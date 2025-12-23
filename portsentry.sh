#!/usr/bin/env bash

set -euo pipefail

# ---- Colors ----
RED=$(tput setaf 1)
GREEN=$(tput setaf 2)
YELLOW=$(tput setaf 3)
CYAN=$(tput setaf 6)
RESET=$(tput sgr0)
BOLD=$(tput bold)

BASELINE_DIR="$(pwd)"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

print_header() {
    printf "\n${BOLD}%-8s %-6s %-22s %-22s %-8s %-s${RESET}\n" \
        "STATE" "PROTO" "LOCAL_ADDRESS" "PEER_ADDRESS" "PID" "PROCESS"
    printf "%-8s %-6s %-22s %-22s %-8s %-s\n" \
        "--------" "------" "----------------------" "----------------------" "--------" "----------------"
}

create_baseline() {
    local outfile="${BASELINE_DIR}/ports_${TIMESTAMP}.txt"

    echo "${CYAN}[*] Creating port baseline: $outfile${RESET}"

    ss -aHtunp | sort > "$outfile"

    # Make immutable
    chattr +i "$outfile"

    echo "${GREEN}[+] Baseline created and made immutable.${RESET}"
    echo "    File: $outfile"
}

compare_baselines() {
    read -rp "Enter FULL path to baseline file #1: " file1
    read -rp "Enter FULL path to baseline file #2: " file2

    [[ -f "$file1" ]] || { echo "${RED}[-] File not found: $file1${RESET}"; exit 1; }
    [[ -f "$file2" ]] || { echo "${RED}[-] File not found: $file2${RESET}"; exit 1; }

    echo "${CYAN}[*] Comparing baselines...${RESET}"

    local added removed

    added=$(comm -13 "$file1" "$file2")
    removed=$(comm -23 "$file1" "$file2")

    if [[ -z "$added" && -z "$removed" ]]; then
        echo "${GREEN}[+] No differences found.${RESET}"
        exit 0
    fi

    print_header

    if [[ -n "$added" ]]; then
        while read -r line; do
            [[ -z "$line" ]] && continue
            printf "${GREEN}%-8s${RESET} %-6s %-22s %-22s %-8s %-s\n" \
                "ADDED" \
                $(echo "$line" | awk '{print $1, $4, $5, $7, $NF}')
        done <<< "$added"
    fi

    if [[ -n "$removed" ]]; then
        while read -r line; do
            [[ -z "$line" ]] && continue
            printf "${RED}%-8s${RESET} %-6s %-22s %-22s %-8s %-s\n" \
                "REMOVED" \
                $(echo "$line" | awk '{print $1, $4, $5, $7, $NF}')
        done <<< "$removed"
    fi
}

# ---- Menu ----
echo
echo "${BOLD}Port Diff Checker${RESET}"
echo "1) Create immutable port baseline"
echo "2) Compare two baseline files"
echo

read -rp "Select option (1 or 2): " choice

case "$choice" in
    1)
        create_baseline
        ;;
    2)
        compare_baselines
        ;;
    *)
        echo "${RED}[-] Invalid selection.${RESET}"
        exit 1
        ;;
esac
