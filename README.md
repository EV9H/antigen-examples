# antigen-examples

Static deploy of example outputs produced under the
[**ANTIGEN.** Claude Code skill](https://github.com/EV9H/ANTIGEN.skill).

**Live:** https://ev9h.github.io/antigen-examples/

This repo holds **only the built artifacts** that GitHub Pages serves. The
original sources (the Next.js project for `01/`, the working scratch space
for `02/` and `03/`) live in the user's local tree at
`~/Dev/AntiGen.skill/test-field/` and are never committed here.

## Specimens

| #  | Title                    | Design language        | Live |
|----|--------------------------|------------------------|------|
| 01 | FRQNCY 88.6              | pirate-broadcast       | [→](https://ev9h.github.io/antigen-examples/01/out/) |
| 02 | 瑞鹿製乳 RUI LU CREAM CO. | apothecary-aubergine   | [→ catalog](https://ev9h.github.io/antigen-examples/02/) · [→ checkout](https://ev9h.github.io/antigen-examples/02/checkout.html) |
| 03 | Index of Specimens       | type-specimen-zero     | [→ gallery](https://ev9h.github.io/antigen-examples/03/) |

## How this gets rebuilt

The `01/out/` directory is a Next.js static export; its asset paths are
prefixed with the deploy URL prefix so they resolve correctly under
`ev9h.github.io/antigen-examples/`.

To regenerate after editing the source under `~/Dev/AntiGen.skill/test-field/`,
run `./sync.sh` from the repo root. It rebuilds `01/` with the right
basePath and copies the artifacts in.

## License

CC-BY-SA-4.0 for the specimen content.
The skill itself is at https://github.com/EV9H/ANTIGEN.skill.
