# Joabe Portfolio

Site de serviços de [Joabe Granvile](https://github.com/joabegranvile): backend, cloud e agentes de IA.

Feito com **Astro** (HTML estático, sem JavaScript no cliente), deploy automático no **GitHub Pages** via GitHub Actions.

## Rodar localmente

```bash
bun install
bun run dev
```

## Build

```bash
bun run build
```

`build` roda `astro check` (tipos) antes do `astro build`. Saída em `dist/`.

## Onde editar

- `src/config.ts`: contato (WhatsApp, e-mail, Formspree), título e descrição do site
- `src/data.ts`: serviços, etapas e stack
- `src/content/cases/*.md`: um arquivo por caso; `order` define a posição
- `src/pages/index.astro`: estrutura da página

O formulário envia para o [Formspree](https://formspree.io); o ID do formulário fica em `src/config.ts`.

O deploy acontece no push para `main` (`.github/workflows/deploy-pages.yml`).
