---
tags:
  - Quartz
  - CSS
  - Theme-Customization
  - Publishing
publish: false
---

# Quartz CSS Fixes Reference

> Documenting solutions for common Quartz publishing issues encountered with the Be Not Deceived vault.

## Problem 1: Invisible Backlinks Visible on Published Site

**Issue:** Using `[[Note|]]` (empty pipe) creates invisible backlinks in Obsidian, but Quartz renders them with the note name as visible text.

**Solution:** CSS to hide the standalone link paragraphs that appear before Bible callouts or word study lists.

**File:** `quartz/styles/custom.scss`

```scss
// HIDE INVISIBLE BACKLINKS (Quartz fix)
// Pattern 1: Blog post - link in <li> directly followed by Bible callout
.el-ul li > a.internal-link:has(+ .callout.bible) {
  display: none !important;
}

// Pattern 2: Bible study notebook - .el-p paragraph with link followed by .el-ul list
.el-p > p > a.internal-link:has(+ .el-ul) {
  display: none !important;
}

// Pattern 3: Link in <li> followed by any list
.el-ul li > a.internal-link:has(+ ul) {
  display: none !important;
}

// Pattern 4: Standalone single-link paragraph
.el-p > p:only-child > a.internal-link:only-child {
  display: none !important;
}
```

## Problem 2: Dracula Plus Theme Colors

**Issue:** Default Dracula Plus has harsh oranges/yellows that hurt eyes. Need cyan/green/purple palette.

**Solution:** Override CSS variables in `quartz/styles/custom.scss` (loads in base layer).

```scss
:root,
.theme-dark,
.theme-light {
  /* Accent colors - replace oranges with cyan/green/purple */
  --text-accent: #8be9fd;          /* Cyan */
  --text-accent-hover: #50fa7b;    /* Green */
  --text-faint: #bd93f9;           /* Purple */
  --text-error: #ff79c6;           /* Pink */
  
  --interactive-hover: #bd93f9;    /* Purple */
  --interactive-accent: #8be9fd;   /* Cyan */
  --interactive-accent-hover: #50fa7b; /* Green */
  
  --blockquote-border: #8be9fd;
  --hr-color: #6272a4;
  --divider-color: #44475a;
  
  /* Headings - no oranges */
  --text-title-h1: #ff79c6;        /* Pink/Magenta */
  --text-title-h2: #bd93f9;        /* Purple */
  --text-title-h3: #ff79c6;        /* Magenta */
  --text-title-h4: #8be9fd;        /* Cyan */
  --text-title-h5: #50fa7b;        /* Green */
  --text-title-h6: #bd93f9;        /* Purple */
  
  /* Quartz variables */
  --secondary: #8be9fd;
  --tertiary: #50fa7b;
  --link-color: #8be9fd;
  --link-color-hover: #50fa7b;
  --nav-item-color: #f8f8f2;       /* File Explorer text */
  --nav-item-color-hover: #8be9fd;
  --nav-item-color-active: #8be9fd;
}
```

**Dark mode specifics:**
```scss
.theme-dark {
  --background-primary: #020517;
  --background-primary-alt: #44475a;
  --background-secondary: #020517;
  --background-secondary-alt: #282a36;
  --text-normal: #f8f8f2;
  --text-muted: #f8f8f2;
}
```

## Problem 3: Bible Callout Icon/Title Color Mismatch

**Issue:** Bible callout icon was purple (#ab58fd) but title link was cyan (from global `--text-accent`). Global rule `a { color: var(--text-accent) !important }` in resource-style.css (loads LAST) was overriding local rules.

**Solution:** Override CSS variables **locally on the callout** so the global rule uses our purple.

**File:** `quartz/styles/custom.scss`

```scss
// SMART FIX: Override --text-accent locally on bible callout
// The global rule 'a { color: var(--text-accent) !important }' uses this variable
.callout[data-callout="bible"] {
  --text-accent: #ab58fd !important;
  --text-accent-hover: #ab58fd !important;
  --link-color: #ab58fd !important;
  --link-color-hover: #ab58fd !important;
  --secondary: #ab58fd !important;
  --color: #ab58fd;
  --bg: #ab58fd1a;
  --border: #ab58fd;
}
```

**Why this works:** The resource-style.css (loaded last) has `a { color: var(--text-accent) !important }`. By setting `--text-accent` on the callout element, all links inside inherit the purple value.

## Key Insights: Quartz CSS Load Order

```
1. custom.scss          → compiled to index-<hash>.css (base layer)
2. Theme CSS (Dracula+) → compiled to component-<hash>.css
3. Plugin CSS           → various component-<hash>.css
4. Snippets             → converted to resource-style-<hash>.css (loads LAST)
```

**Resource-style.css loads LAST**, so its global rules win. To override:
- Use CSS variables that resource-style.css references (like `--text-accent`)
- Or add rules to snippets (they become part of resource-style.css)

## File Explorer Readability

```scss
.explorer-content .nav-file-title,
.explorer-content .nav-folder-title-content,
.explorer-content a.nav-file-title {
  color: var(--nav-item-color) !important;
}
.explorer-content a.nav-file-title:hover,
.explorer-content a.nav-file-title.active {
  color: var(--nav-item-color-hover) !important;
}
```

## Snippet for Resource-Style Layer

**File:** `content/_Notes/_snippets/fix-dracula-contrast.css`

This snippet gets converted to `resource-style-<hash>.css` which loads LAST. Use it for:
- Variable overrides that need to beat theme defaults
- Rules that must override resource-style.css global rules

## Testing Checklist

After changes:
1. `npx quartz build` (clean rebuild)
2. **Restart local server** (`npx quartz build --serve`)
3. **Open in NEW browser tab** (avoids cache)
4. Verify:
   - [ ] Invisible backlinks hidden
   - [ ] Theme colors cyan/green/purple (no orange)
   - [ ] File Explorer text readable
   - [ ] Bible callout icon + title both purple
   - [ ] Word study links work correctly

## Related Files

| File | Purpose |
|------|---------|
| `quartz/styles/custom.scss` | Main custom CSS (base layer) |
| `content/_Notes/_snippets/fix-dracula-contrast.css` | Snippet → resource-style.css (last layer) |
| `quartz.config.yaml` | Theme config, snippet registration |
| `content/Blog/.../06__Once_Saved_Always_Saved.md` | Test page with Bible callouts |
| `content/Bible_Study_Notebook/BSB/NT/1_Corinthians_10v12.md` | Test page with word study pattern |

---

*Created: 2026-12-12 | Last updated: 2026-12-12*