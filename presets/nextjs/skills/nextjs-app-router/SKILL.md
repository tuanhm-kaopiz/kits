---
name: nextjs-app-router
description: >-
  Next.js App Router development with Server Components, route handlers, and
  colocated patterns. Use when building Next.js pages, API routes, or running
  /vibe-code on Next.js projects with this preset.
---

# Next.js App Router Skill

## Decision tree

| Need | Use |
|------|-----|
| Static/cached page | Server Component + fetch |
| User interaction | Client Component (minimal) |
| Mutation | Server Action or Route Handler |
| Auth check | middleware.ts or server layout |

## Per route checklist

- [ ] loading.tsx / error.tsx if async
- [ ] Server vs Client boundary correct
- [ ] No secrets in client bundle
- [ ] Types for params/searchParams (Next 15+)

## Commands (from vibe.config.yaml)

```bash
npm test
npm run lint
npx tsc --noEmit
```
