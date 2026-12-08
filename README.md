# Dart One

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="docs/covers/dart-one.png" alt="Capa Dart One" width="180"></a>
</p>


O volume 1 ensina Dart no pacote **leste**: a lista que a chave não pode contar duas vezes. O volume 2 leva esse pacote até as lojas — Flutter, o app **Bandeja**, o fluxo de publicação.

<p align="center">
  [![Prévia e compra](https://img.shields.io/badge/Pensar_Bem-prévia_e_compra-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one)
  [![Amazon](https://img.shields.io/badge/Amazon-comprar-FF9900?style=for-the-badge)](https://www.amazon.com.br/dp/B0HPMCC33D)
</p>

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


## Como acompanhar o livro

O e-book ensina; esta pasta deixa o programa rodando. Entre em `pt/v1`, construa a imagem e abra um terminal nela. Cada capítulo do livro tem uma pasta de exemplos — a versão do arquivo **naquele ponto da história**, não a versão final.

```bash
cd pt/v1
docker build -t livro .
docker run --rm -it -v "${PWD}:/projeto" livro bash
```

No PowerShell o volume é `"${PWD}:/projeto"`. O projeto final, quando existe, é o sistema inteiro no estado do último capítulo — útil para ver o desenho completo depois de ter construído as peças.


## Com quem este livro conversa

- **[Dart One · volume 2](pt/v2/)** — o pacote vira app, com o fluxo até as lojas
- **[Kotlin One](../kotlin-one/)** — o mesmo problema de mobile, noutra linguagem e noutro ecossistema
- **[Swift One](../swift-one/)** — a fila, o vazio e a tela — o terceiro volume da Mobile One
- **[CI/CD One](../cicd-one/)** — o pipeline que o volume 2 usa para publicar

## Licença

O código é MIT (Thiago Nogueira / Editora Pensar Bem). O texto, as capas e as artes dos livros são da editora.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [catálogo de tecnologia](https://www.pensarbem.com.br/tecnologia)
