pasta="_pdfs"
quando="20261212"
artista="rene-ribeiro"
show="raul-seixas"
local="bar-municipal"
resultado=$pasta/$quando-$artista-$show-$local.pdf

echo ''
echo '#############################'
echo '# Exportando...'
echo '#############################'
echo ''
rr_rs=$pasta/rr-rs.pdf
mscore raul-seixas/rene-ribeiro-raul-seixas.mscx -o $rr_rs

echo ''
echo '#############################'
echo '# Separando...'
echo '#############################'
echo ''

#1-MEU AMIGO PEDRO
#2-OURO DE TOLO.
#3-EU NASCI HÁ DEZ MIL ANOS (Johann)
#4-SOCIEDADE ALTERNATIVA 
#5-MOSCA DA SOPA
#6-AL CAPONE
#7-LET ME SING/BLUE SUEDE SHOES (Elvis Presley)
#8-MALUCO BELEZA
#9-O TREM DAS SETE (Annieli Valério) D+
#10 - COMO VOVÓ JÁ DIZIA
#11-ABRE-TE SESAMO 
#12-GITA 
#13-CAPIM GUINÉ 
#14-MEDO DA CHUVA
#15 - A Maçã (Wellen Ávila)
#16-O DIA EM QUE A TERRA PAROU
#17-TENTE OUTRA VEZ (Ever)
#18- Aluga-se
#19- SUPER HERÓIS (Gigi Furtado)
#20- Metamorfose Ambulante 
#21-CARIMBADOR MALUCO
#22- COWBOY FORA DA LEI

echo ''
echo '#############################'
echo '# Separando...'
echo '#############################'
echo ''
#1-MEU AMIGO PEDRO
f01=$pasta/f01.pdf  
pdftk $rr_rs cat 2-3 output $f01

#2-OURO DE TOLO.
f02=$pasta/f02.pdf  
pdftk $rr_rs cat 4 output $f02

#3-EU NASCI HÁ DEZ MIL ANOS (Johann)
f03=$pasta/f03.pdf  
pdftk $rr_rs cat 5-7 output $f03

#4-SOCIEDADE ALTERNATIVA 
f04=$pasta/f04.pdf  
pdftk $rr_rs cat 10 output $f04

#5-MOSCA DA SOPA
f05=$pasta/f05.pdf  
pdftk $rr_rs cat 11-12 output $f05

#6-AL CAPONE
f06=$pasta/f06.pdf  
pdftk $rr_rs cat 13-14 output $f06

#7-LET ME SING/BLUE SUEDE SHOES (Elvis Presley)
f07=$pasta/f07.pdf  
pdftk $rr_rs cat 19 output $f07

#8-MALUCO BELEZA
f08=$pasta/f08.pdf  
pdftk $rr_rs cat 18 output $f08

#9-O TREM DAS SETE (Annieli Valério) D+
f09=$pasta/f09.pdf  
pdftk $rr_rs cat 15-16 output $f09

#10 - COMO VOVÓ JÁ DIZIA
f10=$pasta/f10.pdf  
pdftk $rr_rs cat 20 output $f10

#11-ABRE-TE SESAMO 
f11=$pasta/f11.pdf  
pdftk $rr_rs cat 23 output $f11

#12-GITA 
f12=$pasta/f12.pdf  
pdftk $rr_rs cat 24-25 output $f12

#13-CAPIM GUINÉ 
f13=$pasta/f13.pdf  
pdftk $rr_rs cat 26 output $f13

#14-MEDO DA CHUVA
f14=$pasta/f14.pdf  
pdftk $rr_rs cat 27 output $f14

#15 - A Maçã (Wellen Ávila)
f15=$pasta/f15.pdf  
pdftk $rr_rs cat 17 output $f15

#16-O DIA EM QUE A TERRA PAROU
f16=$pasta/f16.pdf  
pdftk $rr_rs cat 28-29 output $f16

#16-O DIA EM QUE A TERRA PAROU
f16=$pasta/f16.pdf  
pdftk $rr_rs cat 28-29 output $f16

#17-TENTE OUTRA VEZ (Ever)
f17=$pasta/f17.pdf  
pdftk $rr_rs cat 32-33 output $f17

#18- Aluga-se
f18=$pasta/f18.pdf  
pdftk $rr_rs cat 32-33 output $f18

echo ''
echo '#############################'
echo '# Montando...'
echo '#############################'
echo ''

pdftk $f01 $f02 $f03 $f04 $f05 $f06 $f07 $f08 $f09 $f10 \
      $f11 $f12 $f13 $f14 $f15 $f16 $f17                \
cat output $resultado


echo ''
echo '#############################'
echo '# Enviando...'
echo '#############################'
echo ''
#bt-device -l
#bluetooth-sendto --device=D8:08:31:71:15:A3 $resultado

