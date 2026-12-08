#!/bin/sh
# Desenha o ícone do Bandeja: a bandeja branca com três divisões.
# Gera icone/bandeja-frente.png (fundo transparente),
# icone/bandeja.png (com o fundo petróleo) e loja-destaque.png.
mkdir -p icone
convert -size 1024x1024 xc:none -fill white \
  -draw "roundrectangle 212,292 812,732 56,56" /tmp/bandeja.png
convert -size 1024x1024 xc:none -fill black \
  -draw "roundrectangle 252,332 492,482 28,28" \
  -draw "roundrectangle 532,332 772,482 28,28" \
  -draw "roundrectangle 252,522 772,692 28,28" /tmp/divisoes.png
convert /tmp/bandeja.png /tmp/divisoes.png -compose DstOut \
  -composite PNG32:icone/bandeja-frente.png
convert -size 1024x1024 xc:'#067A8A' icone/bandeja-frente.png \
  -composite -alpha off -depth 8 PNG24:icone/bandeja.png
NOTO=/usr/share/fonts/truetype/noto
convert -size 1024x500 xc:'#067A8A' \
  \( icone/bandeja-frente.png -resize 440x440 \) \
  -geometry +40+30 -composite \
  -font $NOTO/NotoSans-Bold.ttf -pointsize 110 -fill white \
  -annotate +480+290 'Bandeja' -depth 8 PNG24:loja-destaque.png
echo "ícones em icone/ e destaque em loja-destaque.png"
