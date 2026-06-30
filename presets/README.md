# Presets

Stack-specific rules, skills, and `vibe.config.yaml` merged by `install.sh --preset <name>`.

## Categories

| Type | Presets | Use case |
|------|---------|----------|
| **Greenfield** | `nextjs`, `laravel`, `flutter-supabase`, `laravel-vue` | New app from kit conventions |
| **Brownfield** | `vue-element-plus-admin`, `shadcn-vue-admin`, `fastapi` | Clone / existing codebase |

Core skills (`vibe-*`, `frontend-design`, `find-skills`) install with every preset.

## Quick install

```bash
npx @hamanhtuan/vibe-devkit install --preset vue-element-plus-admin .
npx @hamanhtuan/vibe-devkit install --preset shadcn-vue-admin .
npx @hamanhtuan/vibe-devkit install --preset fastapi .
```

## Add a new preset

See [docs/PRESETS.md](../docs/PRESETS.md).

## Registry

Canonical list: [registry.yaml](registry.yaml)
