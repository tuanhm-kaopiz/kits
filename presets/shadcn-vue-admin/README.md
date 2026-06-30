# Preset: shadcn-vue-admin

Brownfield **Vue 3 + shadcn-vue + Tailwind + Vite** admin.

Upstream: https://github.com/Whbbit1999/shadcn-vue-admin

## Install (recommended order)

```bash
git clone https://github.com/Whbbit1999/shadcn-vue-admin.git warehouse-admin
cd warehouse-admin
pnpm install

# Vibe DevKit — AGENTS.md của template đã tồn tại → install KHÔNG ghi đè (mặc định)
npx @hamanhtuan/vibe-devkit install --preset shadcn-vue-admin .
```

### AGENTS.md — hai nguồn instruction

| File | Nội dung |
|------|----------|
| Template `AGENTS.md` | `pnpm build`, lint, cấu trúc repo |
| Vibe `AGENTS.md` (devkit) | Pipeline `/vibe-*`, gates |

**Cách xử lý:**

1. **Giữ template `AGENTS.md`** — thêm cuối file một section:

   ```markdown
   ## Vibe DevKit pipeline
   Đọc thêm: docs/GUIDE.md, docs/vibe/
   Feature mới: vibe new <slug> → /vibe-clarify … /vibe-review
   ```

2. Hoặc rename template → `TEMPLATE-AGENTS.md`, rồi `install --update-core` (chỉ khi team chấp nhận thay AGENTS gốc).

Template còn có `.agents/skills/shadcn-vue-admin/` — **giữ nguyên**; preset skill `shadcn-vue-admin-vibe` bổ sung pipeline, không thay thế.

## First feature (quản lý kho)

```bash
vibe new warehouse --title "Quản lý kho"
/vibe-clarify docs/vibe/001-warehouse
# … full pipeline
```

## Khác `vue-element-plus-admin`

| | shadcn-vue-admin | vue-element-plus-admin |
|--|------------------|------------------------|
| UI | shadcn-vue + Tailwind | Element Plus |
| Preset | `--preset shadcn-vue-admin` | `--preset vue-element-plus-admin` |

Không dùng lẫn preset.

## Requirements

- Node ≥ 22.15, pnpm ≥ 10 (theo upstream `package.json`)
