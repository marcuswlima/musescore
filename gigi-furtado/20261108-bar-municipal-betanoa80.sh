pasta="pdfs"
quando="20261108"
artista="gigi"
show="Betania80"
local="bar-municipal"
resultado=$pasta/$quando-$artista-$show-$local.pdf

echo ''
echo '#############################'
echo '# Exportando...'
echo '#############################'
echo ''
mb80anos=$pasta/mb80anos.pdf
ka=$pasta/ka.pdf

mscore gigi-furtado-maria-betania.mscx -o $mb80anos
mscore ../../kataryna-avila/20260130-Porto-ver-o-rio/katarina-avila-porto-ver-o-rio.mscx  -o $ka
#$musescore gigi-furtado-maria-betania.mscx -o $mb80anos

echo ''
echo '#############################'
echo '# Separando...'
echo '#############################'
echo ''

## bricar-de-viver
bricar_de_viver=pdfs/bricar-de-viver.pdf
echo mb80anos $mb80anos
#pdftk $mb80anos cat 7-8 output $bricar_de_viver

## o_que_queres
#o_que_queres=pdfs/o-que-queres.pdf
#pdftk $mb80anos cat 13 output $o_que_queres


## ta-combinado
#ta-combinado=pdfs/ta-combinado.pdf
#pdftk $mb80anos cat 3-4 output $ta-combinado

#tenha-calma=pdfs/NOITE-LUIZIDIA.pdf


echo ''
echo '#############################'
echo '# Montando...'
echo '#############################'
echo ''
pdftk  \
$bricar_de_viver  \
$o_que_queres \
cat output $resultado


echo ''
echo '#############################'
echo '# Enviando...'
echo '#############################'
echo ''
#bt-device -l
#bluetooth-sendto --device=D8:08:31:71:15:A3 $resultado

