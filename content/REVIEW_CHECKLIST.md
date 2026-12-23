---
title: Content Review Checklist
tags:
publish: false
---

# Pre-Publish Review Checklist

## Frontmatter
- [ ] `title:` present (matches content)
- [ ] `tags:` array with consistent hierarchy (`Root/Subject/Subset`)
- [ ] `publish: true` (unquoted boolean)
- [ ] No `#Todo/...` in body — move to `tags:`

## Links & Formatting
- [ ] **Wikilinks format**: `[[Book ChaptervVerse]]`
- [ ] Do Not Bold Headings
- [ ] Bible callouts use `>[!Bible] [External BSB Reference](url)` format
- [ ] No leading spaces before wikilinks/callouts
- [ ] No extra blank line between wikilink and callout

## Tag Conventions
- [ ] Make sure to use hyphens instead of dashes (except Word Studies)

| Category        | Pattern                    | Examples                             |
| --------------- | -------------------------- | ------------------------------------ |
| BSB Notes       | `BSB/NT/` or `BSB/OT/`     | `BSB/NT/Matthew_24v13`               |
| Topics          | `Topics/Subject`           | `Topics/False_Prophets`              |
| False Doctrines | `False_Doctrines/Name/Ref` | `False_Doctrines/OSAS/Matthew_24v13` |
| Word Studies    | `Greek/G####-term`         | `Greek/G5278-hupomenó`               |
| Todo            | `Todo/Category`            | `Todo/Word-Studies`                  |

## Content Quality
- [ ] Spelling/grammar check
- [ ] Logical flow (sections in correct order)
- [ ] All referenced BSB notes exist (or create them)
- [ ] Greek/Hebrew terms link to Word Studies notes

## Blog-Specific
- [ ] Date in path: `Blog/YYYY/MM - Month/DD - Title.md`
- [ ] Title in frontmatter (not just filename)

---

## Review Process

1. **Create** new content in `_To Review/`
2. **Ask agent** to review: `Review _To Review/filename.md` against REVIEW_CHECKLIST.md
3. Review only the named file, not the whole vault
4. **Move** to `Blog/` or `Bible Study Notebook/` when clean