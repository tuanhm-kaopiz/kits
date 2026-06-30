---
name: vue-inertia
description: >-
  Vue 3 pages and components for Laravel Inertia apps with Tailwind. Use when
  building UI, forms, layouts, or Inertia navigation in laravel-vue projects.
---

# Vue + Inertia Skill (Laravel monolith)

## When to use

Project uses Inertia.js (`@inertiajs/vue3`) or Vue pages under `resources/js/`.

## Page checklist

- [ ] `defineProps` typed
- [ ] Form: `useForm()` + validation errors from Laravel
- [ ] Loading state on submit
- [ ] Tailwind responsive layout
- [ ] `Link` / `router.visit` thay vì full page reload

## File placement

| Type | Path |
|------|------|
| Page | `resources/js/Pages/{Feature}/Index.vue` |
| Component | `resources/js/Components/` |
| Layout | `resources/js/Layouts/` |
| Composable | `resources/js/composables/` |

## Laravel pairing

Mỗi Inertia route cần Controller method trả `Inertia::render('Page/Name', $props)`.
