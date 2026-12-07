---
title: Production Deploy Workflow (Option A)
description: GitHub Action to build Quartz and deploy to AgedLace/AgedLace.github.io
tags:
  - Deployment
  - GitHub Actions
  - Quartz
publish: false
---

# Production Deploy Workflow for `BeNotDeceived-Content` Repo

This workflow builds the Quartz site and pushes the `public/` output to `AgedLace/AgedLace.github.io` (the user site serving `benotdeceived.org`).

## 📁 File Location

```
BeNotDeceived-Content/
└── .github/
    └── workflows/
        └── deploy.yml
```

## 🔧 Required Secrets

In **`BeNotDeceived-Content` repo → Settings → Secrets → Actions**:

| Secret Name | Value | Description |
|-------------|-------|-------------|
| `DEPLOY_TOKEN` | `ghp_xxxxxxxxxxxx` | **Personal Access Token (classic)** with `repo` scope. Must have access to `AgedLace/AgedLace.github.io`. |

> **Create PAT**: GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic) → Generate new token (classic) → Check `repo` → Copy token.

---

## 📄 `.github/workflows/deploy.yml`

```yaml
name: Deploy Quartz to GitHub Pages (Production)

on:
  push:
    branches: [main]
  workflow_dispatch:  # Manual trigger

permissions:
  contents: read
  pages: write      # For actions/deploy-pages (if used)
  id-token: write   # For OIDC token

concurrency:
  group: "production-deploy"
  cancel-in-progress: true

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout source repo
        uses: actions/checkout@v4
        with:
          fetch-depth: 0  # Needed for git-based dates

      - name: Setup Node
        uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: 'npm'

      - name: Cache dependencies
        uses: actions/cache@v4
        with:
          path: ~/.npm
          key: ${{ runner.os }}-node-${{ hashFiles('**/package-lock.json') }}
          restore-keys: |
            ${{ runner.os }}-node-

      - name: Cache Quartz plugins
        uses: actions/cache@v4
        with:
          path: .quartz/plugins
          key: ${{ runner.os }}-plugins-${{ hashFiles('quartz.lock.json') }}
          restore-keys: |
            ${{ runner.os }}-plugins-

      - name: Install dependencies
        run: npm ci

      - name: Install Quartz plugins
        run: npx quartz plugin install

      - name: Build Quartz
        run: npx quartz build

      - name: Verify CNAME in output
        run: |
          if [ ! -f public/CNAME ]; then
            echo "ERROR: CNAME file missing in public/"
            exit 1
          fi
          cat public/CNAME

      - name: Upload build artifact
        uses: actions/upload-pages-artifact@v3
        with:
          path: public

  deploy:
    needs: build
    runs-on: ubuntu-latest
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    steps:
      - name: Deploy to AgedLace/AgedLace.github.io
        id: deployment
        uses: peaceiris/actions-gh-pages@v3
        with:
          personal_token: ${{ secrets.DEPLOY_TOKEN }}
          external_repository: AgedLace/AgedLace.github.io
          publish_branch: main
          publish_dir: ./public
          force: true
          user_name: 'github-actions[bot]'
          user_email: 'github-actions[bot]@users.noreply.github.com'
          commit_message: 'Deploy Quartz site (${{ github.sha }})'
```

---

## 🔄 Alternative: Using `actions/deploy-pages` (OIDC)

If you prefer GitHub's native Pages deployment (requires repo to be the Pages source):

```yaml
# In this case, the workflow lives in AgedLace/AgedLace.github.io repo
# and pulls from BeNotDeceived-Content as a build step.
# More complex — peaceiris/actions-gh-pages above is simpler for cross-repo deploy.
```

---

## ✅ Verification Steps

After first successful run:

1. **Check Action logs**: `Deploy to AgedLace/AgedLace.github.io` step shows commit pushed
2. **Check target repo**: `AgedLace/AgedLace.github.io` main branch has new `index.html`, `CNAME`, etc.
3. **Visit**: `https://benotdeceived.org` — should show new Quartz site
4. **Verify CNAME**: `curl -I https://benotdeceived.org | grep -i cname` or check repo settings

---

## 🛠 Troubleshooting

| Issue | Fix |
|-------|-----|
| `DEPLOY_TOKEN` permission denied | Ensure PAT has `repo` scope and access to `AgedLace/AgedLace.github.io` |
| `CNAME` missing in `public/` | Enable `@quartz-community/cname` plugin + `CNAME` file in source root |
| Old site still showing | Wait 1-2 min for GitHub Pages CDN; hard refresh; check custom domain settings |
| Build fails on `quartz.lock.json` | Run `npx quartz plugin install` locally, commit `quartz.lock.json` |

---

## 📝 Notes

- **Force push** (`force: true`) ensures clean deploy (no merge conflicts)
- **Commit message** includes source SHA for traceability
- **Cache** speeds up subsequent builds significantly
- **`fetch-depth: 0`** enables git-based `created/modified` dates

---

*Add this file to `BeNotDeceived-Content/.github/workflows/deploy.yml` after creating the repo.*