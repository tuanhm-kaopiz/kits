# External skills (laravel-vue preset)

> `frontend-design` moved to **devkit core** — see root `SOURCES.md`. Still listed in preset registry for discoverability.

Vendored from open-source repos for offline install via devkit/npm.

| Skill | Source | Update |
|-------|--------|--------|
| `laravel-specialist` | [jeffallan/claude-skills](https://github.com/jeffallan/claude-skills) | `npx skills add jeffallan/claude-skills --skill laravel-specialist` |
| `vue` | [onmax/nuxt-skills](https://github.com/onmax/nuxt-skills) | `npx skills add onmax/nuxt-skills --skill vue` |
| `docker-expert` | [sickn33/antigravity-awesome-skills](https://github.com/sickn33/antigravity-awesome-skills) | `npx skills add sickn33/antigravity-awesome-skills --skill docker-expert` |

## Refresh vendored copies

```bash
npm run vendor:skills
# or
./scripts/vendor-external-skills.sh
```

Manifest: `external-skills.lock.yaml`

Each skill folder contains `.vibe-source` with repo + vendored date.

## License

Respect upstream licenses in each repository. Devkit bundles copies for convenience; attribution above.
