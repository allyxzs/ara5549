# 🗺️ ARA 5549 · Curador · Bacias Hidrográficas

[![CI](https://github.com/allyxzs/ara5549/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5549/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5549/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5549/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5549/)

## Sobre
Agent local-first e trilíngue para **Bacias Hidrográficas** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 🗺️ Primeiros passos em bacias hidrográficas
- 🗺️ Rotina de bacias hidrográficas
- 🗺️ Erros comuns em bacias hidrográficas
- 🗺️ Revisão de bacias hidrográficas

## Print
![ARA 5549 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5549 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5549.cr` with specs in `spec/ara5549_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
