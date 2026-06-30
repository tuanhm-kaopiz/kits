---
name: flutter-mvvm
description: >-
  Flutter MVVM implementation patterns for feature-first apps with Supabase.
  Use when implementing UI, ViewModels, repositories, or running /vibe-code
  on Flutter projects with this preset.
---

# Flutter MVVM Skill

## When active

Project uses `preset: flutter-supabase` in `vibe.config.yaml`.

## Layer rules

| Layer | Responsibility |
|-------|----------------|
| Screen/Widget | Layout, user input, observe ViewModel |
| ViewModel | State, commands, error mapping |
| Repository | Data fetch/persist, cache policy |
| Service/Client | Supabase RPC, REST, local DB |

## Checklist per screen

- [ ] Loading state
- [ ] Empty state
- [ ] Error state with retry
- [ ] Offline handling (if applicable)

## Test commands (from vibe.config.yaml)

```bash
flutter test
dart analyze
```
