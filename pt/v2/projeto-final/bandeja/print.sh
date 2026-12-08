#!/bin/sh
# Abre o Bandeja num Linux sem monitor e tira um print.
# Uso: sh print.sh tela.png [segundos de espera]
APP=build/linux/x64/release/bundle/bandeja
Xvfb :9 -screen 0 2560x1600x24 >/dev/null 2>&1 &
TELA=$!
sleep 2
DISPLAY=:9 GDK_SCALE=2 $APP >/dev/null 2>&1 &
APLICATIVO=$!
sleep "${2:-6}"
DISPLAY=:9 import -window root "$1"
kill $APLICATIVO $TELA
echo "print salvo em $1"
