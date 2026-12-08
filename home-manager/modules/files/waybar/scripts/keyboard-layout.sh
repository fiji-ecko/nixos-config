#!/usr/bin/env bash
# Waybar custom module: показывает текущую раскладку niri как "<флаг> <код>".
# Слушает event-stream niri и печатает обновление при каждом переключении.

declare -a names=()

flag_for() {
    case "$1" in
        *Russian*)              printf '🇷🇺' ;;
        *English*US*|*English*) printf '🇺🇸' ;;
        *Ukrainian*)            printf '🇺🇦' ;;
        *Belarusian*)           printf '🇧🇾' ;;
        *German*)               printf '🇩🇪' ;;
        *French*)               printf '🇫🇷' ;;
        *Spanish*)              printf '🇪🇸' ;;
        *Italian*)              printf '🇮🇹' ;;
        *Polish*)               printf '🇵🇱' ;;
        *Portuguese*)           printf '🇵🇹' ;;
        *Japanese*)             printf '🇯🇵' ;;
        *Korean*)               printf '🇰🇷' ;;
        *Chinese*)              printf '🇨🇳' ;;
        *Turkish*)              printf '🇹🇷' ;;
        *)                      printf '🏳️' ;;
    esac
}

code_for() {
    case "$1" in
        *Russian*)    printf 'ru' ;;
        *English*)    printf 'en' ;;
        *Ukrainian*)  printf 'uk' ;;
        *Belarusian*) printf 'be' ;;
        *German*)     printf 'de' ;;
        *French*)     printf 'fr' ;;
        *Spanish*)    printf 'es' ;;
        *Italian*)    printf 'it' ;;
        *Polish*)     printf 'pl' ;;
        *Portuguese*) printf 'pt' ;;
        *Japanese*)   printf 'jp' ;;
        *Korean*)     printf 'kr' ;;
        *Chinese*)    printf 'cn' ;;
        *Turkish*)    printf 'tr' ;;
        *)            printf '--' ;;
    esac
}

render() {
    local idx="${1:-}"
    local name="${names[$idx]:-}"
    [[ -z "$name" ]] && return
    printf '%s %s\n' "$(flag_for "$name")" "$(code_for "$name")"
}

niri msg event-stream | while IFS= read -r line; do
    case "$line" in
        "Keyboard layouts changed:"*)
            raw="${line#*names: [}"
            raw="${raw%%]*}"
            names=()
            IFS=',' read -ra parts <<< "$raw"
            for p in "${parts[@]}"; do
                p="${p#"${p%%[![:space:]]*}"}"
                p="${p%"${p##*[![:space:]]}"}"
                p="${p#\"}"; p="${p%\"}"
                names+=("$p")
            done
            idx="${line##*current_idx: }"
            idx="${idx%% *}"
            render "$idx"
            ;;
        "Keyboard layout switched:"*)
            idx="${line##*: }"
            idx="${idx%% *}"
            render "$idx"
            ;;
    esac
done
