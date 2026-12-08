# Dart One — companion source code

<p align="center">
  <a href="../README.md"><img src="https://img.shields.io/badge/PT-Português-6b7280?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="README.md"><img src="https://img.shields.io/badge/EN-English-1D4ED8?style=for-the-badge" alt="English"></a>
</p>


<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="../docs/covers/dart-one-en.png" alt="Cover Dart One Do primeiro print à lista que a chave não pode contar duas vezes" width="180"></a>
  <a href="https://www.pensarbem.com.br/dart-one-v2"><img src="https://pensarbem.b-cdn.net/public/livros/dart-one-v2.jpg" alt="Cover Dart One Volume 2 · Da leste às lojas" width="180"></a>
</p>

**From the first print to the list a key must not count twice — then from the leste package to the stores.**

Official examples, Docker images and final projects for the **Dart One** series from [Editora Pensar Bem](https://www.pensarbem.com.br/tecnologia). The e-book is not in this repository. What you get here is the code the book builds, chapter by chapter, so you can run it, break it and fix it.

<p align="center">
  [![Preview and buy](https://img.shields.io/badge/Pensar_Bem-preview-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one)
  [![Amazon](https://img.shields.io/badge/Amazon-buy-FF9900?style=for-the-badge)](https://www.amazon.com.br/dp/B0HPMCC33D)
  [![Portuguese edition](https://img.shields.io/badge/Edição-português-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one)
</p>
<p align="center">
  [![Preview and buy](https://img.shields.io/badge/Pensar_Bem-preview-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one-v2)
  [![Portuguese edition](https://img.shields.io/badge/Edição-português-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one-v2)
</p>

## Why this repository exists

Every Pensar Bem programming book teaches by building a real system. This repository is the lab bench: one folder per chapter, the file as it stood at that point in the story, a Dockerfile with pinned versions, and a final project when the volume ships a full system.

Search terms this archive is built to answer: source code Dart Flutter mobile app list tests.

## Volumes in this repository

| Book | Folder | Page |
|---|---|---|
| Dart One · Do primeiro print à lista que a chave não pode contar duas vezes | [../pt/v1/](../pt/v1/) | [https://www.pensarbem.com.br/dart-one](https://www.pensarbem.com.br/dart-one) |
| Dart One · Volume 2 · Da leste às lojas | [../pt/v2/](../pt/v2/) | [https://www.pensarbem.com.br/dart-one-v2](https://www.pensarbem.com.br/dart-one-v2) |

## How to run it

1. Clone this repository.
2. Open the volume folder. English trees live under `en/v1` when the English edition has its own filenames; otherwise use `pt/v1` (chapter slugs match the Portuguese edition, which the English book also uses).
3. Follow that folder's README for the Docker command.

```bash
git clone <this-repo-url> dart-one
cd dart-one/pt/v1
```

In PowerShell the Docker volume is `"${PWD}:/projeto"`.

## The book, not the zip

PDF and EPUB — story, commented failures and a free preview — live at [pensarbem.com.br/tecnologia](https://www.pensarbem.com.br/tecnologia). If a file appears in more than one chapter, each chapter folder keeps the version from that point in the book.

### Dart One — Do primeiro print à lista que a chave não pode contar duas vezes

Dart do zero até a lista em que cada criança entra uma vez. A chave inteira e a chave texto não podem contar duas refeições. Um projeto só, a merenda da Cantina Escolar Leste: o app de produção continua abaixo do Dart 3, e a pasta nova nasce na linha 3.

Code: `pt/v1/` (Portuguese filenames, same programs). Book: [https://www.pensarbem.com.br/dart-one](https://www.pensarbem.com.br/dart-one).
### Dart One — Volume 2 · Da leste às lojas

Depois da quarta de 21 de outubro, a contagem que não conta a mesma criança duas vezes sai do papel das 11h e vai para os tablets de todas as cantinas da rede. Flutter tela a tela, com prints reais: o app Bandeja no Android, no iPad e no desktop, as regras da leste dentro dele, e a publicação no Google Play e na App Store, passo a passo.

Code: `pt/v2/` (Portuguese filenames, same programs). Book: [https://www.pensarbem.com.br/dart-one-v2](https://www.pensarbem.com.br/dart-one-v2).


## Languages

- **Português:** [../README.md](../README.md) and code under `pt/`.
- **English:** this page. English-named sources, when they exist, live under `en/`.

## License

Companion code is MIT (Thiago Nogueira / Editora Pensar Bem). Book text, covers and art belong to the publisher and are not in this repository.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [technology catalog](https://www.pensarbem.com.br/tecnologia)
