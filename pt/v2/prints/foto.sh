#!/bin/sh
# foto.sh <pasta do projeto> <saida.png> <largura> <altura> [roteiro]
# Monta o app de desktop com a janela no tamanho pedido, abre no
# Xvfb com escala 2, roda o roteiro de toques e fotografa.
P=$1; SAIDA=$2; W=$3; H=$4; ROT=$5
cd $P
sed -i "s/gtk_window_set_default_size(window, [0-9]*, [0-9]*)/gtk_window_set_default_size(window, $W, $H)/" linux/runner/my_application.cc
flutter build linux --release > /tmp/build-foto.log 2>&1 || { tail -5 /tmp/build-foto.log; exit 1; }
PW=$((W*2)); PH=$((H*2))
Xvfb :9 -screen 0 ${PW}x${PH}x24 >/dev/null 2>&1 &
TELA=$!
sleep 2
DISPLAY=:9 xdotool mousemove 0 $((PH-1))
DISPLAY=:9 GDK_SCALE=2 env ${ESCURO:+GSETTINGS_BACKEND=keyfile} ./build/linux/x64/release/bundle/bandeja > /tmp/app.log 2>&1 &
APP=$!
for i in $(seq 1 90); do DISPLAY=:9 xdotool search --name "^bandeja$" >/dev/null 2>&1 && break; sleep 1; done
sleep ${ESPERA:-25}
toque() { DISPLAY=:9 xdotool mousemove $(($1*2)) $(($2*2)) click 1; sleep ${3:-0.5}; }
if [ -n "$ROT" ]; then . "$ROT"; fi
DISPLAY=:9 xdotool mousemove 2 2
sleep 1
DISPLAY=:9 import -window root "$SAIDA"
kill $APP; sleep 1; kill $TELA
echo "foto $SAIDA"
