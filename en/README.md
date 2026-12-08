# Dart One

<p align="center">
  <a href="../README.md"><img src="https://img.shields.io/badge/PT-Português-6b7280?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="README.md"><img src="https://img.shields.io/badge/EN-English-1D4ED8?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="../docs/covers/dart-one.png" alt="Dart One cover" width="180"></a>
</p>


Volume 1 teaches Dart in the **leste** package: the list a key must not count twice. Volume 2 takes that package to the stores — Flutter, the **Bandeja** app, the publish flow.

<p align="center">
  [![Preview](https://img.shields.io/badge/Pensar_Bem-preview-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one)
  [![Amazon](https://img.shields.io/badge/Amazon-buy-FF9900?style=for-the-badge)](https://www.amazon.com.br/dp/B0HPMCC33D)
</p>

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


## How to follow the book

The e-book teaches; this folder lets the program run. Open `pt/v1`, build the image and start a shell. Each chapter has an examples folder — the file **as it stood at that point in the story**, not the finished system.

```bash
cd pt/v1
docker build -t book .
docker run --rm -it -v "${PWD}:/projeto" book bash
```

In PowerShell the volume is `"${PWD}:/projeto"`. The final project, when present, is the whole system at the last chapter — useful once you have built the pieces.


## How this book connects

- **[Dart One · volume 2](../pt/v2/)** — the package becomes an app, with the path to the stores
- **[Kotlin One](../../kotlin-one/en/README.md)** — the same mobile problem in another language and ecosystem
- **[Swift One](../../swift-one/en/README.md)** — the queue, emptiness and the screen — the third Mobile One title
- **[CI/CD One](../../cicd-one/en/README.md)** — the pipeline volume 2 uses to publish

## License

Companion code is MIT (Thiago Nogueira / Editora Pensar Bem). Book text, covers and art belong to the publisher.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [technology catalog](https://www.pensarbem.com.br/tecnologia)
