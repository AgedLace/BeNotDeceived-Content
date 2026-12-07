---
title: Migration Checklist - Quartz Test → Production
description: Step-by-step plan to migrate BeNotDeceived.org to Quartz with separate test environment
tags:
  - Planning
  - Migration
  - Quartz
publish: false
---

# 🎯 Migration Checklist: BeNotDeceived.org → Quartz

**Goal**: Replace current Jekyll/legacy site at `benotdeceived.org` with Quartz build, while keeping `test.benotdeceived.org` for drafts/experiments.

**Strategy**: Two repos
- **Production Content Repo** → builds to `AgedLace/AgedLace.github.io` (user site)
- **Quartz-Test Repo** → builds to `test.benotdeceived.org` (project site)

---

## 📋 Phase 1: Prepare Test Environment (Quartz-Test)

### DNS & Subdomain
- [ ] Add DNS CNAME: `test` → `AgedLace.github.io` (at DNS provider)
- [ ] Verify DNS: `dig test.benotdeceived.org +short` returns GitHub Pages IPs
- [ ] ✅ **DONE**: Create `CNAME` file in Quartz-Test root: `test.benotdeceived.org`

### Quartz-Test Config Updates
- [ ] Update `quartz.config.yaml`:
  - [ ] `baseUrl: "test.benotdeceived.org"`
  - [ ] `analytics: null` (or test ID)
- [ ] Ensure `@quartz-community/cname` plugin enabled (copies CNAME to public/)
- [ ] Test build: `qbuild` → verify `public/CNAME` exists with correct domain

### GitHub Pages Config (Quartz-Test repo)
- [ ] Settings → Pages → Source: `GitHub Actions` (or `gh-pages` branch)
- [ ] Custom domain: `test.benotdeceived.org` → Save
- [ ] Wait for DNS check → Enable **Enforce HTTPS**
- [ ] Push to trigger deploy: `qsync`
- [ ] Verify: `https://test.benotdeceived.org` loads with SSL

---

## 📋 Phase 2: Create Production Content Repo

### Repo Setup
- [ ] `cd ~/Projects && cp -r Quartz-Test BeNotDeceived-Content`
- [ ] `cd BeNotDeceived-Content && git init`
- [ ] Create GitHub repo: `AgedLace/BeNotDeceived-Content` (private or public)
- [ ] `git remote add origin git@github.com:AgedLace/BeNotDeceived-Content.git`

### Production Config (`BeNotDeceived-Content/quartz.config.yaml`)
- [ ] `baseUrl: ""` (root domain)
- [ ] `CNAME` file in root: `benotdeceived.org`
- [ ] `analytics`: Real GA/Plausible ID
- [ ] `ignorePatterns`: Remove `_Inbox/*` (all notes use `publish: true/false`)
- [ ] Verify `@quartz-community/explicit-publish` enabled
- [ ] Verify `@quartz-community/cname` enabled

### Deploy Workflow (`.github/workflows/deploy.yml`)
- [ ] Create workflow that builds Quartz and pushes `public/` to `AgedLace/AgedLace.github.io` (main branch)
- [ ] Use `peaceiris/actions-gh-pages@v3` or `actions/deploy-pages` with cross-repo permissions
- [ ] Required secrets: `PERSONAL_TOKEN` (PAT with repo scope)

---

## 📋 Phase 3: Migrate Content & Deploy Production

### Content Preparation
- [ ] Audit current `AgedLace/AgedLace.github.io` content
- [ ] Export/convert existing posts to Markdown with frontmatter
- [ ] Copy converted content to `BeNotDeceived-Content/content/`
- [ ] Ensure all production notes have `publish: true` in frontmatter
- [ ] Test build locally: `cd BeNotDeceived-Content && qbuild`

### Deploy Production
- [ ] Push `BeNotDeceived-Content` to GitHub → triggers Action
- [ ] Verify Action completes: builds Quartz, pushes to `AgedLace/AgedLace.github.io`
- [ ] Check `benotdeceived.org` loads new Quartz site
- [ ] Verify all pages, navigation, search, graph work

---

## 📋 Phase 4: Cleanup & Verification

### DNS & Domain
- [ ] Verify `benotdeceived.org` serves new Quartz site
- [ ] Verify `test.benotdeceived.org` still serves test site
- [ ] Remove old `Quartz-Test` subdirectory from `AgedLace/AgedLace.github.io` (if exists)

### Old Repo Cleanup
- [ ] Archive or delete old Jekyll/legacy source in `AgedLace/AgedLace.github.io`
- [ ] Keep only the built output (managed by GitHub Action)

### Testing Checklist
- [ ] Homepage loads
- [ ] Blog posts render correctly
- [ ] Bible Study Notebook pages work
- [ ] Search works
- [ ] Graph view works
- [ ] Dark/light mode toggle works
- [ ] Mobile responsive
- [ ] RSS feed valid (`/index.xml`)
- [ ] Sitemap valid (`/sitemap.xml`)
- [ ] OG images generate
- [ ] 404 page works

---

## 📋 Phase 5: Ongoing Workflow

### Test → Production Promotion
```bash
# When a draft in Quartz-Test is ready:
# 1. Ensure frontmatter has publish: true
# 2. Copy to production repo:
cp ~/Projects/Quartz-Test/content/<path> ~/Projects/BeNotDeceived-Content/content/<path>
# 3. Deploy production:
cd ~/Projects/BeNotDeceived-Content && qsync
```

### Sync Script (Optional)
- [ ] Create `~/scripts/promote.sh` for automated promotion
- [ ] Make executable: `chmod +x ~/scripts/promote.sh`

---

## 🔑 Required Secrets & Tokens

| Secret | Where | Purpose |
|--------|-------|---------|
| `PERSONAL_TOKEN` | `BeNotDeceived-Content` repo secrets | PAT to push to `AgedLace/AgedLace.github.io` |
| `GH_TOKEN` | `Quartz-Test` repo secrets | Auto-provided by GitHub Actions |

---

## 📅 Timeline Estimate

| Phase | Time |
|-------|------|
| Phase 1 (Test subdomain) | 30 min + DNS propagation |
| Phase 2 (Production repo setup) | 1 hour |
| Phase 3 (Content migration) | 2-4 hours (depends on content volume) |
| Phase 4 (Verification) | 1 hour |
| **Total** | **~4-6 hours** |

---

## 🚨 Rollback Plan

If production deploy breaks:
1. Revert `AgedLace/AgedLace.github.io` to previous commit (GitHub Pages serves latest on main)
2. Or: Disable custom domain temporarily, fix, re-enable
3. Test site (`test.benotdeceived.org`) unaffected

---

## 📝 Notes

- **Content stays in `_Inbox/` in test** — only promoted notes go to production
- **Explicit publish** prevents accidental draft leaks
- **Two repos = zero SEO duplicate content risk**
- **Subdomain test = real-world preview** (same theme, plugins, config)

---

*Created: {{date}} | Status: Planning*