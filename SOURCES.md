# Core external skills

Vendored into `.cursor/skills/` on every install. Refresh: `npm run vendor:core-skills`

| Skill | Source | Role in kit |
|-------|--------|-------------|
| `find-skills` | [vercel-labs/skills](https://github.com/vercel-labs/skills) | Discovery layer — via `/vibe-find-skill` after GATE 2 |
| `frontend-design` | [anthropics/skills](https://github.com/anthropics/skills) | Core UI/design — architecture & code phases |

## Install upstream (reference)

```bash
npx skills add https://github.com/anthropics/skills --skill frontend-design
```

## Refresh vendored copies

```bash
npm run vendor:core-skills
# or
./scripts/vendor-core-skills.sh
```

Manifest: `core-external-skills.lock.yaml`

Each skill folder contains `.vibe-source` with repo + vendored date.

## License

Respect upstream `LICENSE.txt` in each skill folder (especially `frontend-design`).
