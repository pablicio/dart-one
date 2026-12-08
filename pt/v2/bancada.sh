#!/bin/sh
# Abre a bancada do livro na pasta atual
docker run -it --rm \
  -v "$PWD":/projeto \
  -v leste-pub:/root/.pub-cache \
  -v leste-gradle:/root/.gradle \
  leste-bancada bash
