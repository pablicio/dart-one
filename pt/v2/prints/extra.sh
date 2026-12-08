#!/bin/sh
mkdir -p /root/.config/glib-2.0/settings
printf "[org/gnome/desktop/interface]
color-scheme='prefer-dark'
" > /root/.config/glib-2.0/settings/keyfile
ESCURO=1 sh /foto.sh /c/16/bandeja /fotos/16-escuro.png 1280 800 /rot/16.sh
sh /foto.sh /c/13/bandeja /fotos/13-dialogo.png 1280 800 /rot/13b.sh
sh /foto.sh /w/b /fotos/03-exemplo.png 1280 800
cp /w/falhas/fila_isolatedDiff.png /fotos/19-diferenca.png
m() { echo "@@@ $1"; }
m PUBGET; cd /c/04/bandeja && rm -rf .dart_tool pubspec.lock && flutter pub get 2>&1
m RUN; cd /c/03/bandeja && cp lib/main.dart /tmp/main03.dart && ( sleep 120; sed -i "s/cantina Leste/cantina Jardim Novo/" lib/main.dart; echo r; sleep 25; echo q; sleep 5 ) | xvfb-run -a flutter run -d linux 2>&1; cp /tmp/main03.dart lib/main.dart
m ANALYZE08; cd /c/08/bandeja && cp lib/telas/fila.dart /tmp/f08.dart && sed -i "/(Pendente(), Pendente()) =>/,+1d" lib/telas/fila.dart && flutter analyze 2>&1 | tail -8; cp /tmp/f08.dart lib/telas/fila.dart
m FIM
