---
name: shadcn-vue-admin-vibe
description: >-
  Vibe DevKit patterns for shadcn-vue-admin brownfield (Vue 3, shadcn-vue,
  Tailwind, TanStack, Pinia). Use in /vibe-architecture and /vibe-code when
  adding admin modules on Whbbit1999/shadcn-vue-admin clone. Read template
  .agents/skills/shadcn-vue-admin for repo conventions.
---

# shadcn-vue-admin + Vibe

## When active

`preset: shadcn-vue-admin` in `vibe.config.yaml`.

## Two layers (important)

| Layer | Purpose |
|-------|---------|
| **Vibe pipeline** | `docs/vibe/NNN-slug/` — spec, tasks, gates |
| **Template skill** | `.agents/skills/shadcn-vue-admin/SKILL.md` — how this repo is organized |

Read template references before coding:

- `.agents/skills/shadcn-vue-admin/references/SYSTEM_KNOWLEDGE_MAP.md`
- `AGENTS.md` in repo root (pnpm commands)

## Before coding a feature module

1. Find closest page: `src/pages/users/`, `billing/`, `tasks/`, etc.
2. Copy patterns: data-table toolbar, form + zod, page layout.
3. Router: `src/router/` + layouts via `vite-plugin-vue-layouts`.
4. Use `src/components/ui/*` — add via `components.json` / shadcn CLI if new primitive needed.

## Stack reminders

- **Lists:** TanStack Vue Table (see billing history table)
- **Forms:** TanStack Vue Form + Zod
- **Data fetching:** TanStack Vue Query in `src/plugins/tanstack-vue-query/`
- **State:** Pinia stores in `src/stores/`

## Architecture phase (warehouse example)

- ADR: API vs mock, auth (template auth pages), table vs card UI
- Map routes: `/warehouse`, `/warehouse/:id`
- Reuse `DataTable` patterns from existing CRUD pages

## Validation commands

```bash
pnpm lint
pnpm test        # vitest
pnpm build       # vue-tsc + vite build — required for non-trivial changes
```

## Anti-patterns

- Element Plus components
- Raw axios if project wraps services in `src/services/`
- Skipping `pnpm build` after router/store changes

## Vibe artifacts only for **new business features**

Template shell (dashboard, marketing) stays out of scope unless spec says so.
