#!/bin/sh
# Dart One, 17-construtores-e-igualdade
set -e
dart run --enable-asserts refeicao.dart
# falha esperada: 5 bandejas é recusada pelo construtor
dart run limite.dart || echo "(erro esperado: bandejas fora de 0 a 3)"
