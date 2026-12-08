# Dart One

<p align="center">
  <a href="../README.md"><img src="https://img.shields.io/badge/PT-Português-6b7280?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="README.md"><img src="https://img.shields.io/badge/EN-English-1D4ED8?style=for-the-badge" alt="English"></a>
</p>


<p align="center">
  <a href="../pt/v1/"><img src="https://img.shields.io/badge/v1-leste-009739?style=for-the-badge" alt="Volume 1 · leste package"></a>
  <a href="../pt/v2/"><img src="https://img.shields.io/badge/v2-Bandeja-009739?style=for-the-badge" alt="Volume 2 · Bandeja app"></a>
</p>
<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="../docs/covers/dart-one.png" alt="Dart One cover" width="180"></a>
</p>


Volume 1 teaches Dart in the **leste** package: the list a key must not count twice. Volume 2 takes that package to the stores — Flutter, the **Bandeja** app, the publish flow.

| Volume | Code | Book |
|---|---|---|
| **1 · leste package** | [open](../pt/v1/) | [preview](https://www.pensarbem.com.br/dart-one) · [Amazon](https://www.amazon.com.br/dp/B0HPMCC33D) |
| **2 · Bandeja app** | [open](../pt/v2/) | [preview](https://www.pensarbem.com.br/dart-one-v2) |

## The system the two volumes build

```mermaid
flowchart TB
  subgraph v1 [Volume 1 · pacote leste]
    APP1[App Dart] --> LISTA[Lista]
    LISTA --> CHAVE[A chave que não pode contar duas vezes]
  end
  subgraph v2 [Volume 2 · Bandeja]
    APP2[Flutter] --> LESTE[Pacote leste]
    APP2 --> LOJAS[Fluxo até as lojas]
    CI[GitHub Actions] --> LOJAS
  end
  v1 --> v2
```


## Run this

The book is at pensarbem.com.br. This folder is the lab: code from each page, in chapter order. Open `pt/v1`, build the image, start a shell.

```bash
cd pt/v1
docker build -t book .
docker run --rm -it -v "${PWD}:/projeto" book bash
```

In PowerShell the volume is `"${PWD}:/projeto"`. If `projeto-final/` (or `projeto/`) is there, that is the system at the last chapter.


## How this book connects

- **[Dart One · volume 2](../pt/v2/)** — the package becomes an app, with the path to the stores
- **[Kotlin One](../../kotlin-one/en/README.md)** — the same mobile problem in another language and ecosystem
- **[Swift One](../../swift-one/en/README.md)** — the queue, emptiness and the screen — the third Mobile One title
- **[CI/CD One](../../cicd-one/en/README.md)** — the pipeline volume 2 uses to publish

## License

Companion code is MIT (Thiago Nogueira / Editora Pensar Bem). Book text, covers and art belong to the publisher.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [technology catalog](https://www.pensarbem.com.br/tecnologia)
