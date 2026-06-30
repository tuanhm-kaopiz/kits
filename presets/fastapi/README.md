# Preset: fastapi

Brownfield **FastAPI** Python API.

## Install

```bash
cd your-fastapi-repo
npx @hamanhtuan/vibe-devkit install --preset fastapi .
```

Edit `vibe.config.yaml`:

- `commands.test` / `lint` / `typecheck` — match your tooling (`poetry`, `uv`, `make test`)
- `context_files` — paths to your `main.py`, config module

## First feature

```bash
vibe new inventory-api --title "Inventory API"
```

Clarify phase: auth model, DB, breaking vs additive API changes.
