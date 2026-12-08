# Dart One

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>


<p align="center">
  <a href="pt/v1/"><img src="https://img.shields.io/badge/v1-Pacote_leste-009739?style=for-the-badge" alt="Volume 1 · Pacote leste"></a>
  <a href="pt/v2/"><img src="https://img.shields.io/badge/v2-Bandeja-009739?style=for-the-badge" alt="Volume 2 · App Bandeja"></a>
</p>
<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="docs/covers/dart-one.png" alt="Capa Dart One" width="180"></a>
</p>


O volume 1 ensina Dart no pacote **leste**: a lista que a chave não pode contar duas vezes. O volume 2 leva esse pacote até as lojas — Flutter, o app **Bandeja**, o fluxo de publicação.

| Volume | Código | Livro |
|---|---|---|
| **1 · Pacote leste** | [abrir](pt/v1/) | [prévia](https://www.pensarbem.com.br/dart-one) · [Amazon](https://www.amazon.com.br/dp/B0HPMCC33D) |
| **2 · App Bandeja** | [abrir](pt/v2/) | [prévia](https://www.pensarbem.com.br/dart-one-v2) |

## O sistema que os dois volumes constroem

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


## Rodar

O livro está em pensarbem.com.br. Aqui é o laboratório: o código da página, na ordem dos capítulos. Entre em `pt/v1`, monte a imagem e abra um terminal.

```bash
cd pt/v1
docker build -t livro .
docker run --rm -it -v "${PWD}:/projeto" livro bash
```

No PowerShell o volume fica `"${PWD}:/projeto"`. Quando tem `projeto-final/` (ou `projeto/`), é o sistema no último capítulo.


## Com quem este livro conversa

- **[Dart One · volume 2](pt/v2/)** — o pacote vira app, com o fluxo até as lojas
- **[Kotlin One](../kotlin-one/)** — o mesmo problema de mobile, noutra linguagem e noutro ecossistema
- **[Swift One](../swift-one/)** — a fila, o vazio e a tela — o terceiro volume da Mobile One
- **[CI/CD One](../cicd-one/)** — o pipeline que o volume 2 usa para publicar

## Licença

O código é MIT (Thiago Nogueira / Editora Pensar Bem). O texto, as capas e as artes dos livros são da editora.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [catálogo de tecnologia](https://www.pensarbem.com.br/tecnologia)
