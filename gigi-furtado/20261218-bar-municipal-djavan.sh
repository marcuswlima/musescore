#!/usr/bin/env bash
# Monta o PDF do repertório: exporta as partituras do MuseScore e
# junta as páginas na ordem do show.
#
# Uso: ./20261204-tuy-cultural.sh [--enviar]
#   --enviar  envia o PDF final via Bluetooth para o dispositivo configurado

set -euo pipefail

# Executa sempre a partir da pasta do script, independente de onde foi chamado
cd "$(dirname "$(readlink -f "$0")")"

#############################
# Configuração do show
#############################
quando="20261218"
artista="gigi-furtado"
show="djavan"
local="bar-municipal"

pasta="_pdfs"
resultado="$pasta/$quando-$artista-$show-$local.pdf"
bluetooth_device="D8:08:31:71:15:A3"

# Partituras de origem: apelido => arquivo .mscx
declare -A fontes=(
    [dgf]="djavan/gigi-furtado-djavan.mscx"
)

# Repertório, na ordem do show: "apelido|páginas|título"
repertorio=(
    "dgf|26|Tanta Saudade"
    "dgf|2-3|Seduzir"
    "dgf|4|Samurai"
    "dgf|5|Se"
    "dgf|7-8|NEM UM DIA"
    "dgf|6|Azul"
    "dgf|22-23|LINHA DO EQUADOR"
    "dgf|16-17|Sina"
    "dgf|28|Açaí"
    "dgf|24|Nuvem Negra"
    "dgf|11-12|Pétala"
    "dgf|9-10|Cigano"
    "dgf|13-14|Milagreiro"
    "dgf|15|Meu Bem Querer"
)

#############################
# Funções auxiliares
#############################
titulo() {
    echo
    echo '#############################'
    echo "# $1"
    echo '#############################'
    echo
}

erro() { echo "ERRO: $*" >&2; exit 1; }

total_paginas() {
    pdftk "$1" dump_data | awk '/^NumberOfPages:/ {print $2}'
}

#############################
# Verificações
#############################
for cmd in mscore pdftk; do
    command -v "$cmd" >/dev/null || erro "comando '$cmd' não encontrado."
done

for apelido in "${!fontes[@]}"; do
    [[ -f "${fontes[$apelido]}" ]] || erro "partitura não encontrada: ${fontes[$apelido]}"
done

mkdir -p "$pasta"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

#############################
titulo 'Exportando...'
#############################
declare -A pdfs
for apelido in "${!fontes[@]}"; do
    pdfs[$apelido]="$tmp/$apelido.pdf"
    echo "-> ${fontes[$apelido]}"
    mscore "${fontes[$apelido]}" -o "${pdfs[$apelido]}" 2>/dev/null \
        || erro "falha ao exportar ${fontes[$apelido]}"
done

#############################
titulo 'Separando...'
#############################
partes=()
n=0
for item in "${repertorio[@]}"; do
    IFS='|' read -r apelido paginas nome <<< "$item"
    [[ -n "${pdfs[$apelido]:-}" ]] || erro "apelido desconhecido '$apelido' em: $item"

    # Confere se as páginas pedidas existem no PDF exportado
    max="$(total_paginas "${pdfs[$apelido]}")"
    ultima="${paginas##*-}"
    (( ultima <= max )) \
        || erro "'$nome': página $ultima não existe em $apelido ($max páginas)."

    n=$((n + 1))
    parte="$(printf '%s/%02d.pdf' "$tmp" "$n")"
    pdftk "${pdfs[$apelido]}" cat "$paginas" output "$parte"
    partes+=("$parte")
    printf '%02d. %-30s %s p.%s\n' "$n" "$nome" "$apelido" "$paginas"
done

#############################
titulo 'Montando...'
#############################
pdftk "${partes[@]}" cat output "$resultado"
echo "Gerado: $resultado ($(total_paginas "$resultado") páginas)"

#############################
if [[ "${1:-}" == "--enviar" ]]; then
    titulo 'Enviando...'
    command -v bluetooth-sendto >/dev/null || erro "bluetooth-sendto não encontrado."
    bluetooth-sendto --device="$bluetooth_device" "$resultado"
fi
