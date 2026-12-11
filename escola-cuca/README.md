# Escola Cuca

Partituras de **contrabaixo elétrico** (Bass Guitar) para as apresentações da Escola Cuca, escritas no MuseScore.

## Entre Vozes

A partitura [entre-vozes/cuca-entrevozes.mscx](entre-vozes/cuca-entrevozes.mscx) reúne as 13 músicas abaixo em sequência, num único arquivo (713 compassos).

| # | Música | Intérprete | Compositor(es) | Compassos | Fórmula | Armadura | Andamento |
|---|--------|------------|----------------|-----------|---------|----------|-----------|
| 1 | Retalhos de Cetim | Benito de Paula | Benito de Paula | 1–40 | 2/4 | sem acidentes | 𝅗𝅥 = 60 |
| 2 | Amor, Meu Grande Amor | Angela Ro Ro | Angela Ro Ro, Ana Terra | 41–100 | 6/8 | 3 sustenidos | 𝅘𝅥. = 65 |
| 3 | Sangrando | Ana Carolina | Gonzaginha | 101–155 | 6/8 | 1 bemol | 𝅘𝅥. = 51 |
| 4 | A La Brasileira | Lucinha Bastos | Alfredo Reis, Príncipe | 156–192 | 4/4 | 4 sustenidos | 𝅘𝅥 = 124 |
| 5 | Tudo Pode Mudar | Metrô | Joe Euthanazia, Ronaldo Santos | 193–257 | 2/4 → 4/4 | 3 sustenidos | 𝅘𝅥 = 60 → 156 |
| 6 | The Sound of Silence | Simon & Garfunkel | Paul Simon | 258–338 | 4/4 (com compassos em 2/4) | 1 sustenido | 𝅘𝅥 = 100 |
| 7 | It's Too Late | Carole King | Carole King, Toni Stern | 339–370 | 4/4 | sem armadura | 𝅘𝅥 = 103 |
| 8 | Close to You | Carpenters | Burt Bacharach, Hal David | 371–448 | 12/8 | 1 sustenido → 4 bemóis | 𝅘𝅥. = 89 |
| 9 | We're All Alone | Rita Coolidge | Boz Scaggs | 449–519 | 4/4 | 4 sustenidos | 𝅘𝅥 = 138 |
| 10 | Fly Me to the Moon | Frank Sinatra | Bart Howard | 520–539 | 12/8 | sem armadura | 𝅘𝅥. = 119 |
| 11 | My Way | Frank Sinatra | Claude François, Jacques Revaux, Paul Anka | 540–588 | 4/4 | sem acidentes | 𝅘𝅥 = 76 |
| 12 | O Pôr do Sol | Fernando Mendes | Fernando Mendes | 589–645 | 4/4 | sem armadura | 𝅘𝅥 = 130 |
| 13 | I Will Always Love You | Whitney Houston | Dolly Parton | 646–713 | 4/4 | 3 sustenidos → 5 sustenidos | 𝅘𝅥 = 66 |

> Os compositores de *Sound of Silence*, *It's Too Late*, *Close to You*, *We're All Alone*, *Fly Me to the Moon*, *My Way* e *I Will Always Love You* não constam na partitura; foram completados aqui.

### Repertório do show — Tuy Cultural (04/12/2026)

O script [20261204-tuy-cultural.sh](20261204-tuy-cultural.sh) exporta as partituras e monta o PDF do show em `_pdfs/`, juntando músicas do Entre Vozes com músicas de outros projetos:

| # | Música | Partitura |
|---|--------|-----------|
| 1 | Retalhos de Cetim | Entre Vozes |
| 2 | Amor, Meu Grande Amor | Entre Vozes |
| 3 | Pauapixuna | [kataryna-avila/porto-ver-o-rio](../kataryna-avila/porto-ver-o-rio/) |
| 4 | Sangrando | Entre Vozes |
| 5 | A La Brasileira | Entre Vozes |
| 6 | Tudo Pode Mudar | Entre Vozes |
| 7 | Presentimento | [juan-lennon/porto-ver-o-rio](../juan-lennon/porto-ver-o-rio/) |
| 8 | The Sound of Silence | Entre Vozes |
| 9 | It's Too Late | Entre Vozes |
| 10 | Close to You | Entre Vozes |
| 11 | We're All Alone | Entre Vozes |
| 12 | Madalena | [simone-almeida/por-elas-e-pra-elas](../simone-almeida/por-elas-e-pra-elas/) |
| 13 | Fly Me to the Moon | Entre Vozes |
| 14 | My Way | Entre Vozes |
| 15 | O Pôr do Sol | Entre Vozes |
| 16 | I Will Always Love You | Entre Vozes |

```bash
./20261204-tuy-cultural.sh            # gera o PDF
./20261204-tuy-cultural.sh --enviar   # gera e envia via Bluetooth
```

### Gravações de referência

O script [entre-vozes/mp3/download.sh](entre-vozes/mp3/download.sh) usa o [yt-dlp](https://github.com/yt-dlp/yt-dlp) para baixar do YouTube os áudios de referência, em MP3:

- Benito de Paula – Retalhos de Cetim
- Angela Ro Ro – Amor Meu Grande Amor
- Ana Carolina – Sangrando
- Metrô – Tudo Pode Mudar
- Simon & Garfunkel – The Sound of Silence
- Carole King – It's Too Late
- Carpenters – Close to You
- Rita Coolidge – We're All Alone
- Frank Sinatra – Fly Me to the Moon
- Frank Sinatra – My Way
- Fernando Mendes – O Pôr do Sol
- Whitney Houston – I Will Always Love You

*A La Brasileira* ainda não tem gravação ativa no script (a linha está comentada).

```bash
cd entre-vozes/mp3
sh download.sh
```

Os arquivos `.mp3` ficam fora do repositório (estão no `.gitignore`).

### Exportar o PDF

```bash
mscore entre-vozes/cuca-entrevozes.mscx -o cuca-entrevozes.pdf
```
