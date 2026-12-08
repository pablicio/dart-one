# Dart One · volume 1

<p align="center">
  <a href="../../README.md"><img src="https://img.shields.io/badge/PT-Português-009739?style=for-the-badge" alt="Português"></a>
  &nbsp;
  <a href="../../en/README.md"><img src="https://img.shields.io/badge/EN-English-6b7280?style=for-the-badge" alt="English"></a>
</p>


<p align="center">
  <a href="../v1/"><img src="https://img.shields.io/badge/v1-Pacote_leste-009739?style=for-the-badge" alt="Volume 1 · Pacote leste"></a>
  <a href="../v2/"><img src="https://img.shields.io/badge/v2-Bandeja-6b7280?style=for-the-badge" alt="Volume 2 · App Bandeja"></a>
</p>
<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="../../docs/covers/dart-one.png" alt="Capa Dart One" width="220"></a>
</p>

<p align="center">
  <a href="https://www.pensarbem.com.br/dart-one"><img src="https://img.shields.io/badge/Prévia-Pensar_Bem-009739?style=for-the-badge" alt="Prévia e compra"></a>
  <a href="https://www.amazon.com.br/dp/B0HPMCC33D"><img src="https://img.shields.io/badge/Amazon-comprar-FF9900?style=for-the-badge" alt="Amazon"></a>
</p>

Dart do primeiro `print` à lista. O pacote `leste` é o projeto; cada capítulo em `capitulos/` é um passo até a chave deixar de contar duas vezes.

## Rodar

O livro está em pensarbem.com.br. Aqui é o laboratório: o código da página, na ordem dos capítulos. Nesta pasta, monte a imagem e abra um terminal.

```bash
cd .
docker build -t livro .
docker run --rm -it -v "${PWD}:/projeto" livro bash
```

No PowerShell o volume fica `"${PWD}:/projeto"`. Quando tem `projeto-final/` (ou `projeto/`), é o sistema no último capítulo.

## Com quem este livro conversa

- **[Volume 2](../v2/)** — o app Bandeja e as lojas
