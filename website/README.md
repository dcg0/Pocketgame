# PocketGame website

Página promocional de PocketGame dentro del repositorio principal del juego.

## Desarrollo local

```bash
pnpm install
pnpm dev
```

## Build

```bash
pnpm install --frozen-lockfile
pnpm build
```

El workflow `.github/workflows/deploy-pages.yml` construye `website/` y publica `website/dist` en GitHub Pages cada vez que se actualiza `main`.
