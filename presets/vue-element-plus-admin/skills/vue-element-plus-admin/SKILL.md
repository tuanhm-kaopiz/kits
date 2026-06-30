---
name: vue-element-plus-admin
description: >-
  Patterns for vue-element-plus-admin brownfield projects (Vue 3, TS, Element
  Plus, Vite). Use in /vibe-architecture and /vibe-code when adding admin
  modules on cloned template. Match existing views, router, api, mock layers.
---

# Vue Element Plus Admin

## When active

`preset: vue-element-plus-admin` in `vibe.config.yaml`, or brownfield clone of
[kailong321200875/vue-element-plus-admin](https://github.com/kailong321200875/vue-element-plus-admin).

## Before coding

1. Read `src/views/` for list/form patterns (copy nearest module).
2. Read `src/router/` — how routes and `meta` (title, permission) are defined.
3. Check `mock/` vs real API in `.env.*` — clarify in `spec.md`.
4. Run `pnpm dev` / lint commands from `vibe.config.yaml`.

## Adding a business module (e.g. warehouse)

| Step | Deliverable |
|------|-------------|
| Router | `src/router/modules/warehouse.ts` + register |
| API | `src/api/warehouse/` + types |
| Mock | `mock/warehouse/index.ts` if using mock server |
| Views | `src/views/Warehouse/` List.vue, Detail.vue, components/ |
| Menu | Permission code aligned with backend or static menu config |

## Element Plus conventions

- Tables: `ElTable` + `ElPagination` — match column slot patterns in repo
- Forms: `ElForm` `rules` + `formRef.validate()`
- Dialogs: `ElDialog` for create/edit when list pages use that pattern
- Messages: `ElMessage` / `ElMessageBox` — same as existing CRUD pages

## Architecture phase hints

- ADR: mock vs real API, permission model, module folder naming
- Dependencies: list existing modules to mirror (e.g. `views/Authorization/`)

## Anti-patterns

- New state library — use project Pinia setup
- Raw `fetch` if project uses wrapped `axios` instance in `src/axios/`
- Skipping i18n when `locales/` already used on similar pages

## Commands (from vibe.config.yaml)

```bash
pnpm run lint
pnpm run ts:check
pnpm run build   # before review when UI changed
```
