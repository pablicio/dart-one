#!/bin/sh
# Confere o capítulo na bancada: análise, testes e o app de desktop.
cd bandeja
flutter pub get
flutter analyze
flutter test
flutter build linux --release
flutter build apk --debug
flutter build apk --release
