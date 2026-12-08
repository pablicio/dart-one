# Dart One — código-fonte dos livros

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>


<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="docs/covers/dart-one.png" alt="Capa Dart One Do primeiro print à lista que a chave não pode contar duas vezes" width="180"></a>
  <a href="https://www.pensarbem.com.br/dart-one-v2"><img src="https://pensarbem.b-cdn.net/public/livros/dart-one-v2.jpg" alt="Capa Dart One Volume 2 · Da leste às lojas" width="180"></a>
</p>

**Do primeiro print à lista que a chave não pode contar duas vezes — e do pacote leste às lojas.**

Acervo oficial de exemplos, Docker e projetos finais da série **Dart One**, da [Editora Pensar Bem](https://www.pensarbem.com.br/tecnologia). O e-book não entra neste repositório: aqui está o código que o livro constrói, capítulo a capítulo, para você rodar, quebrar e consertar.

<p align="center">
  [![Prévia e compra](https://img.shields.io/badge/Pensar_Bem-prévia_e_compra-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one)
  [![Amazon](https://img.shields.io/badge/Amazon-comprar-FF9900?style=for-the-badge)](https://www.amazon.com.br/dp/B0HPMCC33D)
</p>

<p align="center">
  [![Prévia e compra](https://img.shields.io/badge/Pensar_Bem-prévia_e_compra-009739?style=for-the-badge)](https://www.pensarbem.com.br/dart-one-v2)
</p>

## Por que este repositório existe

Cada livro da Pensar Bem ensina construindo um sistema de verdade. Este repositório é o laboratório: pastas por capítulo, a versão do arquivo naquele ponto da história, o Dockerfile com as versões fixadas e, quando o volume fecha um sistema, o projeto final.

Palavras que o leitor busca e que este acervo cobre: código-fonte Dart Flutter app mobile lista testes.

## Volumes neste repositório

| Livro | Pasta | Página |
|---|---|---|
| [Dart One · Do primeiro print à lista que a chave não pode contar duas vezes](pt/v1/) | [`pt/v1/`](pt/v1/) | [https://www.pensarbem.com.br/dart-one](https://www.pensarbem.com.br/dart-one) |
| [Dart One · Volume 2 · Da leste às lojas](pt/v2/) | [`pt/v2/`](pt/v2/) | [https://www.pensarbem.com.br/dart-one-v2](https://www.pensarbem.com.br/dart-one-v2) |

## Como usar

1. Clone este repositório (ou baixe só o volume que está lendo).
2. Entre na pasta do volume, em português: `pt/v1`, `pt/v2`, …
3. Siga o `README.md` da pasta — o comando Docker está lá.
4. Abra a pasta `capitulos/` do capítulo que está lendo e rode o arquivo.

```bash
git clone <url-deste-repositorio> dart-one
cd dart-one/pt/v1
```

No PowerShell o volume do Docker é `"${PWD}:/projeto"`.

## O livro, não o zip

O PDF e o EPUB — com a história, os erros comentados e a prévia grátis — ficam em [pensarbem.com.br/tecnologia](https://www.pensarbem.com.br/tecnologia). Este código é o acompanhamento. Se um arquivo aparece em mais de um capítulo, a pasta de cada capítulo guarda a versão daquele ponto do livro.

### Dart One — Do primeiro print à lista que a chave não pode contar duas vezes

Dart do zero até a lista em que cada criança entra uma vez. A chave inteira e a chave texto não podem contar duas refeições. Um projeto só, a merenda da Cantina Escolar Leste: o app de produção continua abaixo do Dart 3, e a pasta nova nasce na linha 3.

Código em [`pt/v1/`](pt/v1/). Livro: [https://www.pensarbem.com.br/dart-one](https://www.pensarbem.com.br/dart-one).
### Dart One — Volume 2 · Da leste às lojas

Depois da quarta de 21 de outubro, a contagem que não conta a mesma criança duas vezes sai do papel das 11h e vai para os tablets de todas as cantinas da rede. Flutter tela a tela, com prints reais: o app Bandeja no Android, no iPad e no desktop, as regras da leste dentro dele, e a publicação no Google Play e na App Store, passo a passo.

Código em [`pt/v2/`](pt/v2/). Livro: [https://www.pensarbem.com.br/dart-one-v2](https://www.pensarbem.com.br/dart-one-v2).


## Idiomas

- **Português:** código em `pt/`, documentação neste README.
- **English:** [en/README.md](en/README.md). Quando a edição em inglês tem nomes de arquivo próprios, o código fica em `en/v1`, `en/v2`, …

## Licença

O código deste acervo está sob a licença MIT (Thiago Nogueira / Editora Pensar Bem). O texto, as capas e as artes dos livros são da editora e não entram neste repositório.

— [Editora Pensar Bem](https://www.pensarbem.com.br) · [catálogo de tecnologia](https://www.pensarbem.com.br/tecnologia)
