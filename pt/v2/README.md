# Dart One — Volume 2 · Da leste às lojas

<p align="center">
  <a href="../../README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="../../en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>


<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one-v2">
    <img src="https://pensarbem.b-cdn.net/public/livros/dart-one-v2.jpg" alt="Capa do livro Dart One Volume 2 · Da leste às lojas, Editora Pensar Bem" width="260">
  </a>
</p>


<p align="center">
  [![Prévia e compra](https://img.shields.io/badge/Pensar_Bem-prévia_e_compra-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one-v2)
</p>

Código-fonte oficial para acompanhar o livro **Dart One: Volume 2 · Da leste às lojas**. Exemplos por capítulo, ambiente Docker e o projeto que o livro constrói. O e-book (PDF/EPUB) fica em [https://www.pensarbem.com.br/dart-one-v2](https://www.pensarbem.com.br/dart-one-v2).

Depois da quarta de 21 de outubro, a contagem que não conta a mesma criança duas vezes sai do papel das 11h e vai para os tablets de todas as cantinas da rede. Flutter tela a tela, com prints reais: o app Bandeja no Android, no iPad e no desktop, as regras da leste dentro dele, e a publicação no Google Play e na App Store, passo a passo.

## Como executar

Abra esta pasta no terminal. Com o Docker instalado e aberto:

```bash
docker build -t leste-bancada .
sh bancada.sh
```

No PowerShell o volume é `"${PWD}:/projeto"`.

Cada capítulo do livro tem uma pasta em `capitulos/` (ou o equivalente deste volume). Entre na pasta do capítulo que está lendo e rode o arquivo. O primeiro é:

`capitulos/`

## O que tem neste volume

- `capitulos/` — um arquivo por exemplo, na ordem do livro
- `Dockerfile` — versões fixadas para repetir a saída da página
- projeto final, quando o volume fecha um sistema (`projeto-final/`, `projeto/` ou equivalente)



Se um arquivo aparece em mais de um capítulo, a pasta de cada capítulo guarda a versão daquele ponto do livro.

## Comprar o livro

- Página e prévia: [https://www.pensarbem.com.br/dart-one-v2](https://www.pensarbem.com.br/dart-one-v2)
- Catálogo de tecnologia: [https://www.pensarbem.com.br/tecnologia](https://www.pensarbem.com.br/tecnologia)


Série completa: [README da série](../../README.md).

Fonte: Editora Pensar Bem · https://www.pensarbem.com.br
