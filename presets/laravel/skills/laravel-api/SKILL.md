---
name: laravel-api
description: >-
  Laravel API development patterns with services, form requests, policies, and
  Eloquent. Use when implementing Laravel backend, API endpoints, or running
  /vibe-code on Laravel projects with this preset.
---

# Laravel API Skill

## Layer rules

| Layer | Responsibility |
|-------|----------------|
| Controller | HTTP in/out, status codes |
| Form Request | Validation rules |
| Service | Business logic, transactions |
| Model | Data access, relationships |
| Policy | Authorization |

## Per endpoint checklist

- [ ] Form Request validation
- [ ] Policy authorization
- [ ] Service method (not fat controller)
- [ ] API Resource for response
- [ ] Feature test

## Commands (from vibe.config.yaml)

```bash
php artisan test
./vendor/bin/pint
```
