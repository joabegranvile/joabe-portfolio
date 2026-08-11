# Joabe Portfolio

Portfólio pessoal de [Joabe Granvile](https://github.com/joabegranvile) — desenvolvedor backend focado em sistemas distribuídos e microsserviços.

Feito com **Flutter web** + **MobX** (store de reatividade), tema dark, deploy automático no **GitHub Pages** via GitHub Actions.

## Funcionalidades

- Seções: Início (hero), Stack, Projetos, Contato
- Tema dark/light alternável via store MobX
- Card de terminal animado no hero
- Projetos reais do GitHub com tags e links
- Layout responsivo (mobile / desktop)

## Stack

- Flutter 3.44+ (web)
- MobX + flutter_mobx (estado reativo)
- google_fonts, url_launcher, http

## Rodar localmente

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

## Build web

```bash
flutter build web --release --base-href /joabe-portfolio/
```

O deploy acontece automaticamente no push para `main` (`.github/workflows/deploy-pages.yml`).

## Estrutura

```
lib/
├── data/        → dados estáticos (projetos, skills)
├── models/      → modelos
├── stores/      → stores MobX
├── theme/       → cores e tema
└── widgets/     → seções e componentes
```
