# Projeto final — dart-one

`leste/` é o pacote da Cantina Escolar Leste na manhã de 21 de outubro
de 2026 (capítulo 33): lê o arquivo dos tablets, conta cada criança uma
vez e grava a lista das 11h. `painel/` é o ensaio da tela da parede
(capítulo 32), que usa a `leste` por `path:`.

Dentro do contêiner do livro:

```bash
cd projeto-final/leste
dart pub get
dart run leste:versao
dart analyze
dart test
dart run leste registros/2026-10-21.json 2026-10-21
dart compile exe bin/leste.dart -o leste.exe
```

Códigos de saída da lista: 0 (lista gravada), 64 (uso), 65 (arquivo
estragado), 66 (arquivo não encontrado).

```bash
cd ../painel
dart pub get
dart run painel
```
