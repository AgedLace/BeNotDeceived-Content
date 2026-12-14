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
- [ ] **Wikilinks use pretty format**: `[[Book Chapter:Verse]]` not `[[Book_ChaptervVerse]]`
- [ ] Do Not Bold Headings
- [ ] Bible callouts use `>[!Bible] [Reference BSB](url)` format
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
| Todo            | `Todo/Category`            | `Todo/Word_Studies`                  |

## Content Quality
- [ ] Spelling/grammar check
- [ ] Logical flow (sections in correct order)
- [ ] All referenced BSB notes exist (or create them)
- [ ] Greek/Hebrew terms link to Word_Studies notes

## Blog-Specific
- [ ] Date in path: `Blog/YYYY/MM - Month/DD__Title.md`
- [ ] Title in frontmatter (not just filename)

---

## Review Process

1. **Create** new content in `To_Review/`
2. **Self-review** against checklist
3. **Ask agent** to review: `Review To_Review/filename.md`
4. **Move** to `Blog/` or `Bible_Study_Notebook/` when clean