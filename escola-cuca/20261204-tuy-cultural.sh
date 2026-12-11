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
quando="20261204"
artista="escola-cuca"
show="entre-vozes"
local="tuy-cultural"

pasta="_pdfs"
resultado="$pasta/$quando-$artista-$show-$local.pdf"
bluetooth_device="D8:08:31:71:15:A3"

# Partituras de origem: apelido => arquivo .mscx
declare -A fontes=(
    [cev]="entre-vozes/cuca-entrevozes.mscx"
    [ka]="../kataryna-avila/porto-ver-o-rio/kataryna-avila-porto-ver-o-rio.mscx"
    [jl]="../juan-lennon/porto-ver-o-rio/ruan-lennon-porto-ver-o-rio.mscx"
    [sa]="../simone-almeida/por-elas-e-pra-elas/202412/por-elas-e-pra-elas.mscx"
)

# Repertório, na ordem do show: "apelido|páginas|título"
repertorio=(
    "cev|1|Retalhos de Cetim"
    "cev|2|Amor Meu Grande Amor"
    "ka|13-14|Pauapuxina"
    "cev|3|Sangrando"
    "cev|4|A la Brasileira"
    "cev|5-6|Tudo pode Mudar"
    "jl|37-38|Presentimento"
    "cev|7-8|The Sound of Silence"
    "cev|9|It's Too Late"
    "cev|10-11|Close to You"
    "cev|12|We're All Alone"
    "sa|14|Madalena"
    "cev|13|Fly me to Moon"
    "cev|14|My Way"
    "cev|15-16|O por do Sol"
    "cev|17|I Will Always Love You"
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
