---
title: Migration Step-by-Step Instructions
description: Exact commands and steps for each phase of the migration
tags:
  - Migration
  - Tutorial
  - Quartz
publish: false
---

# 📖 Step-by-Step Migration Instructions

Follow each phase in order. Run commands in your terminal (or via herdr/pi).

---

## 🔧 Prerequisites

```bash
# Verify you have these tools
git --version
node --version  # Should be 20+
npm --version
gh --version    # GitHub CLI (optional but helpful)

# Set your GitHub username
export GH_USER="AgedLace"
```

---

## 📋 Phase 1: Test Subdomain Setup (30 min + DNS)

### 1.1 Add DNS CNAME Record

**At your DNS provider** (Namecheap, Cloudflare, GoDaddy, etc.):

| Type | Name | Value | TTL |
|------|------|-------|-----|
| CNAME | test | AgedLace.github.io | Auto |

> **If using Cloudflare**: Proxy status = **DNS only** (gray cloud) for GitHub Pages.

### 1.2 Verify DNS Propagation

```bash
# Run every few minutes until it returns 4 IPs
dig test.benotdeceived.org +short

# Expected output (order may vary):
# 185.199.108.153
# 185.199.109.153
# 185.199.110.153
# 185.199.111.153
```

### 1.3 Update Quartz-Test Config

```bash
cd ~/Projects/Quartz-Test

# Edit quartz.config.yaml - change baseUrl
# Find line: baseUrl: "BeNotDeceived/Quartz-Test"
# Change to: baseUrl: "test.benotdeceived.org"

# Using sed:
sed -i 's|baseUrl: "BeNotDeceived/Quartz-Test"|baseUrl: "test.benotdeceived.org"|' quartz.config.yaml

# Verify
grep baseUrl quartz.config.yaml
```

### 1.4 Verify CNAME File Exists

```bash
# Already created earlier
cat CNAME
# Should output: test.benotdeceived.org
```

### 1.5 Verify cname Plugin Enabled

```bash
grep -A2 "cname" quartz.config.yaml
# Should show:
# - source: "@quartz-community/cname"
#   enabled: true
```

### 1.6 Test Build Locally

```bash
qbuild

# Verify CNAME copied to output
cat public/CNAME
# Should output: test.benotdeceived.org
```

### 1.7 Push to Trigger Deploy

```bash
git add -A
git commit -m "Configure test.benotdeceived.org subdomain"
git push origin v5
```

### 1.8 Configure GitHub Pages (Quartz-Test Repo)

**In browser**: Go to `https://github.com/AgedLace/Quartz-Test/settings/pages`

1. **Source**: `GitHub Actions` (if using workflow) OR `Deploy from branch` → `gh-pages` / `/(root)`
2. **Custom domain**: `test.benotdeceived.org` → **Save**
3. Wait for green checkmark "DNS check passed"
4. **Enforce HTTPS** ✓ (may take a few minutes)

### 1.9 Verify Test Site Live

```bash
# Wait 2-5 minutes after deploy completes
curl -I https://test.benotdeceived.org
# Should return: 200 OK with SSL

# Open in browser
# https://test.benotdeceived.org
```

---

## 📋 Phase 2: Create Production Content Repo (1 hour)

### 2.1 Create Repo Locally

```bash
cd ~/Projects
cp -r Quartz-Test BeNotDeceived-Content
cd BeNotDeceived-Content

# Remove test-specific files
rm -rf public .quartz-cache node_modules
rm CNAME  # Will create production CNAME

# Initialize git
git init
git branch -m main
```

### 2.2 Create Production CNAME

```bash
echo "benotdeceived.org" > CNAME
cat CNAME
```

### 2.3 Update Production Config

```bash
# Edit quartz.config.yaml for production
cat > quartz.config.yaml << 'EOF'
# yaml-language-server: $schema=./quartz/plugins/quartz-plugins.schema.json
configuration:
  pageTitle: Be Not Deceived
  pageTitleSuffix: ""
  enableSPA: true
  enablePopovers: true
  analytics:
    provider: plausible  # or google-analytics
    plausibleDataDomain: benotdeceived.org
  locale: en-US
  baseUrl: ""  # Root domain
  ignorePatterns:
    - _Templates
    - _Exports
    - .trash
    - .obsidian
    - AGENTS.md
  theme:
    fontOrigin: googleFonts
    cdnCaching: true
    typography:
      header: Schibsted Grotesk
      body: Source Sans Pro
      code: IBM Plex Mono
    colors:
      lightMode:
        light: "#faf8f8"
        lightgray: "#e5e5e5"
        gray: "#727272"
        darkgray: "#4e4e4e"
        dark: "#2b2b2b"
        secondary: "#284b63"
        tertiary: "#587971"
        highlight: rgba(143, 159, 169, 0.15)
        textHighlight: "#fff23688"
      darkMode:
        light: "#161618"
        lightgray: "#393639"
        gray: "#7f7f7f"
        darkgray: "#d4d4d4"
        dark: "#ebebec"
        secondary: "#7b97aa"
        tertiary: "#84a59d"
        highlight: rgba(143, 159, 169, 0.15)
        textHighlight: "#b3aa0288"
  links:
    markdownLinkResolution: shortest
  contentIndex:
    enableSiteMap: true
    enableRSS: true
plugins:
  - source: "@quartz-community/created-modified-date"
    enabled: true
    options:
      defaultDateType: modified
      priority:
        - frontmatter
        - git
        - filesystem
    order: 10
  - source: "@quartz-community/syntax-highlighting"
    enabled: true
    options:
      theme:
        light: github-light
        dark: github-dark
      keepBackground: false
    order: 20
  - source: "@quartz-community/obsidian-flavored-markdown"
    enabled: true
    options:
      enableInHtmlEmbed: false
      enableCheckbox: true
      comments: true
      highlight: true
      wikilinks: true
      callouts: true
      mermaid: false
      parseTags: true
      parseBlockReferences: true
      enableYouTubeEmbed: true
      enableVideoEmbed: true
      foldHeadings: true
      foldLists: true
    order: 40
  - source: "@quartz-community/github-flavored-markdown"
    enabled: true
    order: 30
  - source: "@quartz-community/table-of-contents"
    enabled: true
    order: 50
    layout:
      position: right
      priority: 30
  - source: "@quartz-community/description"
    enabled: true
    order: 70
  - source: "@quartz-community/latex"
    enabled: false
    options:
      renderEngine: katex
    order: 80
  - source: "@quartz-community/citations"
    enabled: false
    order: 85
  - source: "@quartz-community/ox-hugo"
    enabled: false
    order: 91
  - source: "@quartz-community/roam"
    enabled: false
    order: 92
  - source: "@quartz-themes/core"
    enabled: true
    options:
      theme: Dracula Plus
      mode: both
  - source: "@quartz-community/explicit-publish"
    enabled: true
  - source: "@quartz-community/unlisted-pages"
    enabled: true
    options: {}
    order: 45
  - source: "@quartz-community/encrypted-pages"
    enabled: false
    options:
      iterations: 600000
      passwordField: password
      unlistWhenEncrypted: false
      outputPath: static/encryptedContentIndex.json
  - source: "@quartz-community/stacked-pages"
    enabled: false
    layout:
      position: afterBody
      priority: 50
      display: all
  - source: "@quartz-community/alias-redirects"
    enabled: true
  - source: "@quartz-community/short-permalinks"
    enabled: true
    options:
      optIn: true
    layout:
      position: beforeBody
      priority: 25
  - source: "@quartz-community/favicon"
    enabled: true
  - source: "@quartz-community/og-image"
    enabled: true
  - source: "@quartz-community/cname"
    enabled: true
  - source: "@quartz-community/canvas-page"
    enabled: false
  - source: "@quartz-community/content-page"
    enabled: true
  - source: "@quartz-community/folder-page"
    enabled: true
  - source: "@quartz-community/tag-page"
    enabled: true
  - source: "@quartz-community/explorer"
    enabled: true
    layout:
      position: left
      priority: 50
  - source: "@quartz-community/graph"
    enabled: true
    layout:
      position: right
      priority: 10
  - source: "@quartz-community/search"
    enabled: true
    layout:
      position: left
      priority: 20
      group: toolbar
      groupOptions:
        grow: true
  - source: "@quartz-community/backlinks"
    enabled: true
    options:
      hideWhenEmpty: true
    layout:
      position: right
      priority: 50
  - source: "@quartz-community/article-title"
    enabled: true
    layout:
      position: beforeBody
      priority: 10
  - source: "@quartz-community/content-meta"
    enabled: true
    layout:
      position: beforeBody
      priority: 20
  - source: "@quartz-community/tag-list"
    enabled: true
    layout:
      position: beforeBody
      priority: 30
  - source: "@quartz-community/page-title"
    enabled: true
    layout:
      position: left
      priority: 10
  - source: "@quartz-community/darkmode"
    enabled: true
    layout:
      position: left
      priority: 30
      group: toolbar
  - source: "@quartz-community/reader-mode"
    enabled: false
    layout:
      position: left
      priority: 35
      group: toolbar
  - source: "@quartz-community/breadcrumbs"
    enabled: true
    layout:
      position: beforeBody
      priority: 5
      condition: not-index
  - source: "@quartz-community/comments"
    enabled: false
    options:
      provider: giscus
      options: {}
    layout:
      position: afterBody
      priority: 10
  - source: "@quartz-community/footer"
    enabled: true
    options:
      links:
        Discord Community: https://discord.gg/cRFFHYye7t
      message: 'Licensed under <a href="/license">CC BY 4.0</a> | <a href="https://discord.gg/cRFFHYye7t">Quartz Discord Community</a>'
    layout:
      position: footer
      priority: 50
  - source: "@quartz-community/recent-notes"
    enabled: true
  - source: "@quartz-community/spacer"
    enabled: true
    options: {}
    order: 25
    layout:
      position: left
      priority: 25
      display: mobile-only
  - source: "@quartz-community/bases-page"
    enabled: true
    options: {}
    order: 50
  - source: "@quartz-community/note-properties"
    enabled: true
    options:
      includeAll: false
      includedProperties:
        - description
        - tags
        - aliases
      excludedProperties: []
      hidePropertiesView: true
    order: 5
    layout:
      position: beforeBody
      priority: 15
      display: all
  - source: "@quartz-community/obsidian-plugin-excalidraw"
    enabled: false
    options:
      enableInteraction: true
      darkMode: auto
      exportPadding: 20
    order: 50
layout:
  groups:
    toolbar:
      priority: 35
      direction: row
      gap: 0.5rem
  byPageType:
    "404":
      positions:
        beforeBody: []
        left: []
        right: []
    content: {}
    folder:
      exclude:
        - reader-mode
      positions:
        right: []
    tag:
      exclude:
        - reader-mode
      positions:
        right: []
    canvas: {}
    bases: {}
EOF
```

### 2.4 Create GitHub Repo

```bash
# Option A: Using GitHub CLI (if installed)
gh repo create AgedLace/BeNotDeceived-Content --private --source=. --push

# Option B: Manual (browser)
# 1. Go to https://github.com/new
# 2. Owner: AgedLace
# 3. Name: BeNotDeceived-Content
# 4. Private/Public: your choice
# 5. Don't initialize with README
# 6. Create repository
# 7. Then run:
git remote add origin git@github.com:AgedLace/BeNotDeceived-Content.git
git push -u origin main
```

### 2.5 Install Dependencies & Test Build

```bash
cd ~/Projects/BeNotDeceived-Content
npm ci
npx quartz plugin install
qbuild

# Verify
cat public/CNAME
# Should output: benotdeceived.org
```

---

## 📋 Phase 3: Create Deploy Workflow & Secret (30 min)

### 3.1 Create Personal Access Token (PAT)

**In browser**:
1. Go to `https://github.com/settings/tokens` → **Tokens (classic)**
2. **Generate new token (classic)**
3. Name: `Quartz Deploy to AgedLace.github.io`
4. Expiration: 90 days (or custom)
5. Scopes: ✓ **repo** (full control of private repos)
6. **Generate token** → **Copy immediately** (you won't see it again)

### 3.2 Add Secret to Production Repo

**In browser**: Go to `https://github.com/AgedLace/BeNotDeceived-Content/settings/secrets/actions`

1. **New repository secret**
2. Name: `DEPLOY_TOKEN`
3. Secret: *paste your PAT*
4. **Add secret**

### 3.3 Create Deploy Workflow

```bash
cd ~/Projects/BeNotDeceived-Content
mkdir -p .github/workflows
```

Create `.github/workflows/deploy.yml`:
```bash
cat > .github/workflows/deploy.yml << 'EOF'
name: Deploy Quartz to GitHub Pages (Production)

on:
  push:
    branches: [main]
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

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
          fetch-depth: 0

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
EOF
```

### 3.4 Push Workflow & Trigger First Deploy

```bash
cd ~/Projects/BeNotDeceived-Content
git add .github/workflows/deploy.yml
git commit -m "Add production deploy workflow"
git push origin main
```

### 3.5 Monitor First Deploy

**In browser**: `https://github.com/AgedLace/BeNotDeceived-Content/actions`

- Watch the workflow run
- Should complete in 3-5 minutes
- Check `AgedLace/AgedLace.github.io` main branch for new files

---

## 📋 Phase 4: Content Migration (2-4 hours)

### 4.1 Audit Current Production Content

```bash
# Clone current production repo to inspect
cd ~/Projects
git clone https://github.com/AgedLace/AgedLace.github.io.git AgedLace.github.io-backup
cd AgedLace.github.io-backup
ls -la
# Note structure: where are blog posts, pages, assets?
```

### 4.2 Convert Existing Content

**For each existing page/post**:
1. Copy content to `BeNotDeceived-Content/content/` preserving structure
2. Add frontmatter with `publish: true`
3. Convert any Jekyll/Liquid syntax to Markdown

Example frontmatter:
```yaml
---
title: "Post Title"
date: 2026-12-06
description: "One-line summary for SEO/social"
tags:
  - Blog/Topic
  - Bible/Study
publish: true
---
```

### 4.3 Copy Assets

```bash
# Copy images, PDFs, etc.
cp -r ~/Projects/AgedLace.github.io-backup/assets/* ~/Projects/BeNotDeceived-Content/content/
# Or wherever your assets live
```

### 4.4 Test Production Build

```bash
cd ~/Projects/BeNotDeceived-Content
qbuild

# Check for errors
# Verify key pages exist in public/
ls public/blog/
ls public/bible_study_notebook/
```

### 4.5 Deploy Production

```bash
git add -A
git commit -m "Migrate content from legacy site"
git push origin main
# Watch GitHub Action deploy to AgedLace/AgedLace.github.io
```

---

## 📋 Phase 5: Verification & Cleanup (1 hour)

### 5.1 Verify Production Site

```bash
# Check each:
curl -I https://benotdeceived.org
# 200 OK, SSL valid

# In browser, verify:
# - Homepage loads
# - Blog posts render
# - Bible Study Notebook works
# - Search functions
# - Graph view loads
# - Dark/light toggle works
# - Mobile responsive
# - RSS: https://benotdeceived.org/index.xml
# - Sitemap: https://benotdeceived.org/sitemap.xml
# - OG images on social shares
```

### 5.2 Verify Test Site Still Works

```bash
curl -I https://test.benotdeceived.org
# Should still work independently
```

### 5.3 Remove Old Subdirectory (Optional)

```bash
# In AgedLace/AgedLace.github.io repo (the deployed branch)
# Remove the old Quartz-Test folder if it exists
cd ~/Projects/AgedLace.github.io-backup
git rm -r Quartz-Test 2>/dev/null || true
git commit -m "Remove old test subdirectory"
git push origin main
```

### 5.4 Archive Old Source

```bash
# In AgedLace/AgedLace.github.io repo settings
# Option A: Rename main branch to "legacy-jekyll"
# Option B: Keep only built output (managed by Action)
# Option C: Delete repo after confirming new site works
```

---

## 📋 Phase 6: Ongoing Promotion Workflow

### 6.1 Manual Promotion (When Ready)

```bash
# In Quartz-Test, when a draft is ready:
# 1. Edit frontmatter: publish: true
# 2. Copy to production:
cp ~/Projects/Quartz-Test/content/Blog/2026/12-December/ready-post.md \
   ~/Projects/BeNotDeceived-Content/content/Blog/2026/12-December/ready-post.md

# 3. Deploy production:
cd ~/Projects/BeNotDeceived-Content
git add content/Blog/2026/12-December/ready-post.md
git commit -m "Promote: ready-post"
git push origin main
```

### 6.2 Create Promotion Script (Optional)

```bash
cat > ~/scripts/promote.sh << 'EOF'
#!/bin/bash
# Usage: ./promote.sh "path/to/note.md"

set -e
NOTE="$1"
TEST_DIR="$HOME/Projects/Quartz-Test"
PROD_DIR="$HOME/Projects/BeNotDeceived-Content"

if [ -z "$NOTE" ]; then
  echo "Usage: $0 <relative-path-from-content>"
  exit 1
fi

if [ ! -f "$TEST_DIR/content/$NOTE" ]; then
  echo "ERROR: $TEST_DIR/content/$NOTE not found"
  exit 1
fi

echo "Promoting: $NOTE"
cp "$TEST_DIR/content/$NOTE" "$PROD_DIR/content/$NOTE"

# Ensure publish: true
sed -i 's/publish: false/publish: true/' "$PROD_DIR/content/$NOTE"

cd "$PROD_DIR"
git add "content/$NOTE"
git commit -m "Promote: $NOTE"
git push origin main
echo "✅ Promoted and deployed!"
EOF

chmod +x ~/scripts/promote.sh

# Usage:
# ~/scripts/promote.sh "Blog/2026/12-December/my-post.md"
```

---

## 🔑 Quick Reference: Key Commands

| Task | Command |
|------|---------|
| Build test | `cd ~/Projects/Quartz-Test && qbuild` |
| Deploy test | `cd ~/Projects/Quartz-Test && qsync` |
| Build production | `cd ~/Projects/BeNotDeceived-Content && qbuild` |
| Deploy production | `cd ~/Projects/BeNotDeceived-Content && qsync` |
| Check test site | `curl -I https://test.benotdeceived.org` |
| Check prod site | `curl -I https://benotdeceived.org` |
| View test logs | `https://github.com/AgedLace/Quartz-Test/actions` |
| View prod logs | `https://github.com/AgedLace/BeNotDeceived-Content/actions` |

---

## 🆘 Troubleshooting Quick Fixes

| Problem | Fix |
|---------|-----|
| `DEPLOY_TOKEN` permission denied | Regenerate PAT with `repo` scope; ensure it has access to `AgedLace/AgedLace.github.io` |
| CNAME not in `public/` | Enable `@quartz-community/cname` plugin; ensure `CNAME` file in repo root |
| Old site still shows | Wait 2-5 min for CDN; hard refresh (Cmd+Shift+R); check Pages settings |
| Build fails on `quartz.lock.json` | Run `npx quartz plugin install` locally; commit `quartz.lock.json` |
| DNS not propagating | Check TTL; use `dig @1.1.1.1 test.benotdeceived.org` to bypass cache |
| HTTPS not enabling | Wait for DNS check to pass in GitHub Pages settings; then enable |

---

## 📅 Tomorrow's Starting Point

When you resume, start here:

```bash
# 1. Check DNS propagation
dig test.benotdeceived.org +short

# 2. If DNS ready, continue Phase 1.3+
# If not, wait and check again later

# 3. Your working directory
cd ~/Projects/Quartz-Test
```

---

*Save this file. Run commands top-to-bottom. Check off each step in the Migration_Checklist.md note.*