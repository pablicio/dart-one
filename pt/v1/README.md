# Dart One — Do primeiro print à lista que a chave não pode contar duas vezes

<p align="center">
  <a href="../../README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="../../en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>


<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one">
    <img src="../../docs/covers/dart-one.png" alt="Capa do livro Dart One Do primeiro print à lista que a chave não pode contar duas vezes, Editora Pensar Bem" width="260">
  </a>
</p>


<p align="center">
  [![Prévia e compra](https://img.shields.io/badge/Pensar_Bem-prévia_e_compra-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one)
  [![Amazon](https://img.shields.io/badge/Amazon-comprar-FF9900?style=for-the-badge)](https://www.amazon.com.br/dp/B0HPMCC33D)
</p>

Código-fonte oficial para acompanhar o livro **Dart One: Do primeiro print à lista que a chave não pode contar duas vezes**. Exemplos por capítulo, ambiente Docker e o projeto que o livro constrói. O e-book (PDF/EPUB) fica em [https://www.pensarbem.com.br/dart-one](https://www.pensarbem.com.br/dart-one).

Dart do zero até a lista em que cada criança entra uma vez. A chave inteira e a chave texto não podem contar duas refeições. Um projeto só, a merenda da Cantina Escolar Leste: o app de produção continua abaixo do Dart 3, e a pasta nova nasce na linha 3.

## Como executar

Abra esta pasta no terminal. Com o Docker instalado e aberto:

```bash
docker build -t dart-one .
docker run --rm -it -v "${PWD}:/projeto" dart-one bash
```

No PowerShell o volume é `"${PWD}:/projeto"`.

Cada capítulo do livro tem uma pasta em `capitulos/` (ou o equivalente deste volume). Entre na pasta do capítulo que está lendo e rode o arquivo. O primeiro é:

`capitulos/ (65 arquivos)`

## O que tem neste volume

- `capitulos/` — um arquivo por exemplo, na ordem do livro
- `Dockerfile` — versões fixadas para repetir a saída da página
- projeto final, quando o volume fecha um sistema (`projeto-final/`, `projeto/` ou equivalente)

### Arquivos por capítulo

Os exemplos deste volume estão nas pastas de projeto listadas acima.


Se um arquivo aparece em mais de um capítulo, a pasta de cada capítulo guarda a versão daquele ponto do livro.

## Comprar o livro

- Página e prévia: [https://www.pensarbem.com.br/dart-one](https://www.pensarbem.com.br/dart-one)
- Catálogo de tecnologia: [https://www.pensarbem.com.br/tecnologia](https://www.pensarbem.com.br/tecnologia)
- Amazon: [https://www.amazon.com.br/dp/B0HPMCC33D](https://www.amazon.com.br/dp/B0HPMCC33D)

Série completa: [README da série](../../README.md).

Fonte: Editora Pensar Bem · https://www.pensarbem.com.br
