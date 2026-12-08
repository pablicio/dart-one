# Dart One · volume 2

<p align="center">
  <a href="../../README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="../../en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>

<p align="center">
  [![Prévia e compra](https://img.shields.io/badge/Pensar_Bem-prévia_e_compra-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one)
  [![Amazon](https://img.shields.io/badge/Amazon-comprar-FF9900?style=for-the-badge)](https://www.amazon.com.br/dp/B0HPMCC33D)
</p>

Do pacote leste às lojas. Flutter, o app Bandeja, o fluxo de GitHub Actions. `projeto-final/bandeja/` é o app; `capitulos/` guarda o estado de cada dia.

```mermaid
flowchart LR
  LESTE[Pacote leste] --> APP[Bandeja]
  APP --> GHA[GitHub Actions]
  GHA --> LOJAS[Lojas]
```


## Como acompanhar o livro

O e-book ensina; esta pasta deixa o programa rodando. Entre em `.`, construa a imagem e abra um terminal nela. Cada capítulo do livro tem uma pasta de exemplos — a versão do arquivo **naquele ponto da história**, não a versão final.

```bash
cd .
docker build -t livro .
docker run --rm -it -v "${PWD}:/projeto" livro bash
```

No PowerShell o volume é `"${PWD}:/projeto"`. O projeto final, quando existe, é o sistema inteiro no estado do último capítulo — útil para ver o desenho completo depois de ter construído as peças.

## Com quem este livro conversa

- **[Volume 1](../v1/)** — o pacote que este app usa
- **[CI/CD One](../../../cicd-one/)** — o pipeline por trás do Actions
