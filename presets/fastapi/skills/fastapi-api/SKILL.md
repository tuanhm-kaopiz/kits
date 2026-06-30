---
name: fastapi-api
description: >-
  FastAPI patterns for brownfield Python APIs. Use in /vibe-architecture and
  /vibe-code for routers, schemas, services, Alembic, and pytest on existing
  FastAPI codebases.
---

# FastAPI API Skill

## When active

`preset: fastapi` in `vibe.config.yaml`.

## Before coding

1. Locate router registration in `app/main.py` or `api/router.py`.
2. Mirror nearest feature: router + schema + service + model + tests.
3. Read `pyproject.toml` / `requirements.txt` for actual stack (SQLAlchemy sync/async, etc.).

## New endpoint checklist

- [ ] `APIRouter` with prefix and tags
- [ ] Request/response Pydantic models
- [ ] Service function with clear inputs/outputs
- [ ] DB session handling (commit/rollback)
- [ ] `pytest` tests: happy path + validation error
- [ ] OpenAPI still valid (`/` docs)

## Architecture ADR topics

- Sync vs async SQLAlchemy
- Pagination style (cursor vs offset)
- Error response shape (project convention)
- Auth: JWT, API key, OAuth2 — match existing `core/security`

## Commands (from vibe.config.yaml)

```bash
pytest
ruff check .
# mypy if configured
```

Adjust in `vibe.config.yaml` if project uses `poetry run`, `uv run`, etc.

## Anti-patterns

- Business logic in router handlers
- Returning SQLAlchemy models directly
- Breaking existing API versioning (`/api/v1`)
