# Escola Cuca

Partituras de **contrabaixo elétrico** (Bass Guitar) para as apresentações da Escola Cuca, escritas no MuseScore.

## Entre Vozes

A partitura [entre-vozes/cuca-entrevozes.mscx](entre-vozes/cuca-entrevozes.mscx) reúne as músicas abaixo em sequência, num único arquivo.

| # | Música | Intérprete | Compassos | Fórmula | Armadura | Andamento |
|---|--------|------------|-----------|---------|----------|-----------|
| 1 | Retalhos de Cetim | Benito de Paula | 1–39 | 2/4 | sem acidentes | 𝅗𝅥 = 60 |
| 2 | Amor, Meu Grande Amor | Angela Ro Ro | 40–99 | 6/8 | 3 sustenidos | 𝅘𝅥. = 65 |
| 3 | Sangrando | Ana Carolina | 100–154 | 6/8 | 1 bemol | 𝅘𝅥. = 51 |

### Gravações de referência

O script [entre-vozes/mp3/download.sh](entre-vozes/mp3/download.sh) usa o [yt-dlp](https://github.com/yt-dlp/yt-dlp) para baixar do YouTube os áudios de referência, em MP3:

- Benito de Paula – Retalhos de Cetim
- Angela Ro Ro – Amor Meu Grande Amor
- Ana Carolina – Sangrando
- Metrô – Tudo Pode Mudar *(ainda sem partitura)*

```bash
cd entre-vozes/mp3
sh download.sh
```

Os arquivos `.mp3` ficam fora do repositório (estão no `.gitignore`).

### Exportar o PDF

```bash
mscore entre-vozes/cuca-entrevozes.mscx -o cuca-entrevozes.pdf
```
