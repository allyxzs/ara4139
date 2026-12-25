# 🏠 ARA 4139 · Guia · Adoção responsável

[![CI](https://github.com/allyxzs/ara4139/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4139/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4139/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4139/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4139/)

## Sobre
Agent de cuidado pet local-first e trilíngue para **Adoção responsável** no papel de **Guia**. Orientações educativas, mitos e verdades e perguntas frequentes.

- 🏠 Casa preparada
- 🏠 Plano da primeira semana
- 🏠 Agendar veterinário
- 🏠 Identificação e microchip

## Print
![ARA 4139 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4139 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: dados do pet e do tutor ficam no seu navegador (localStorage), sem contas e sem rastreamento. Conteúdo de saúde é educativo e não substitui veterinário.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4139.cr` with specs in `spec/ara4139_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
