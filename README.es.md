# ⛵ ARA 5571 · Organizador · Navegación Fluvial

[![CI](https://github.com/allyxzs/ara5571/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5571/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5571/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5571/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5571/)

## Acerca de
Agente local-first y trilingüe para **Navegación Fluvial** en el rol de **Organizador**. Organiza invitados, confirmaciones, mesas y responsabilidades.

- ⛵ Metas de navegación fluvial
- ⛵ Kit de navegación fluvial
- ⛵ Calendario de navegación fluvial
- ⛵ Favoritos de navegación fluvial

## Captura
![ARA 5571 screenshot](docs/screenshot.png)

## Demostración
![ARA 5571 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir organismos oficiales y profesionales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5571.cr` with specs in `spec/ara5571_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
