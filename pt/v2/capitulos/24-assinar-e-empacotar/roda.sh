#!/bin/sh
# Confere o capítulo na bancada: análise, testes e o app de desktop.
cd bandeja
flutter pub get
flutter analyze
flutter test
flutter build linux --release
if [ ! -f android/key.properties ]; then
  mkdir -p /tmp/chaves
  [ -f /tmp/chaves/teste.jks ] || keytool -genkeypair \
    -keystore /tmp/chaves/teste.jks -alias envio \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass teste-teste -keypass teste-teste \
    -dname "CN=Teste, O=Teste, C=BR"
  printf "storePassword=teste-teste\nkeyPassword=teste-teste\nkeyAlias=envio\nstoreFile=/tmp/chaves/teste.jks\n" > android/key.properties
  CRIADA=1
fi
flutter build appbundle
keytool -printcert -jarfile build/app/outputs/bundle/release/app-release.aab | grep Owner
[ -n "$CRIADA" ] && rm android/key.properties
true
