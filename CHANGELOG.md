# Changelog

## [0.2.4] — 2026-06-30

### Added

- Brownfield preset `shadcn-vue-admin` ([Whbbit1999/shadcn-vue-admin](https://github.com/Whbbit1999/shadcn-vue-admin))

## [0.2.3] — 2026-06-30

### Added

- Brownfield presets: `vue-element-plus-admin`, `fastapi`
- [docs/PRESETS.md](docs/PRESETS.md) — hướng dẫn thêm preset mới
- [presets/README.md](presets/README.md) — greenfield vs brownfield index
- Registry `kind: greenfield | brownfield`

## [0.2.2] — 2026-06-30

### Added

- Core skill `frontend-design` ([anthropics/skills](https://github.com/anthropics/skills)) — vendored for all installs
- **`docs/GUIDE.md`** — hướng dẫn sử dụng đầy đủ cho đội dev

### Changed

- Removed duplicate `frontend-design` from `laravel-vue` preset vendor (now core-only)

## [0.2.1] — 2026-06-30

### Added

- Skill discovery layer: vendored `find-skills` (vercel-labs/skills)
- Wrapper skill `vibe-find-skill` + `/vibe-find-skill` command
- Rule `03-skill-discovery.mdc` — discovery after GATE 2 only
- `npm run vendor:core-skills` + `core-external-skills.lock.yaml`
- `.vibe/skills-installed.log.example` for install audit

## [0.2.0] — 2026-06-30

### Added

- CLI: `vibe new <slug>`, `vibe set-active`, `vibe trace <AC-id>`
- `active_feature` in `vibe.config.yaml` for multi-feature projects
- `gate_mode`: `strict` | `normal` | `relaxed` (wired in validator)
- `require_human_approval` option for spec/architecture sign-off
- Semantic validators (ADR, AC wording, problem statement, tasks mapping)
- GATE OVERRIDE audit log: `.vibe/override-log.md`
- Example feature: `docs/vibe/000-example-user-login/` (gold standard)
- Pytest suite in `tests/`
- GitHub Action: `.github/workflows/vibe-validate.yml`
- PR template with Vibe checklist
- `afterFileEdit` hook: tasks.md sync reminder
- `constitution.patch.md` support in `install.sh`
- Expanded vibe-* skills (full playbooks)

### Changed

- Cursor hook `failClosed: true` for gate enforcement
- Broader code-intent patterns in `gate-check`
- Gate-check uses `active_feature` instead of always latest folder

### Fixed

- Clarify blocking detection (header/separator rows no longer false-positive)

## [0.1.1] — initial

- 7-phase pipeline, presets, install.sh, basic validate CLI
