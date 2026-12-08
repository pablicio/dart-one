#!/bin/sh
# Dart One, 29: o Dart 3 aceita >=2.19.0 <3.0.0 e compila com as regras do 2.19
cd ensaio
dart pub get --offline
dart run bin/velho.dart
dart run bin/novo.dart || echo '(erro esperado: records desligados na versão 2.19)'
