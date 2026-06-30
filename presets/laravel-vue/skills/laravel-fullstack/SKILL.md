---
name: laravel-fullstack
description: >-
  Laravel + Vue 3 + Tailwind fullstack in one repo with Docker. Use when
  implementing backend (controllers, services, migrations) or full-stack features
  in laravel-vue preset projects.
---

# Laravel Fullstack Skill

## Stack

- Backend: Laravel (PHP container)
- Frontend: Vue 3 + Vite + Tailwind
- Runtime: Docker Compose

## Implementation order (typical feature)

1. Migration + Model + Policy
2. Form Request + Service + Controller
3. Route (web/Inertia or api)
4. Vue Page/Component + composable
5. Feature test (PHPUnit) + FE lint

## Docker-first commands

Read `docker.php_service` from `vibe.config.yaml` (default: `app`).

```bash
docker compose exec app php artisan make:migration ...
docker compose exec app php artisan test
docker compose exec app ./vendor/bin/pint --test
npm run lint
npm run build
```

## Do not

- Run `php artisan` on host if project is Docker-only
- Skip Form Request / Policy for user input
- Put business logic in Vue components
