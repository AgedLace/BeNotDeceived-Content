
## Description

This vault is where I would like to do my personal Blogging and Bible Studies.

## Where Things Live

Blog -> `Blog/YYYY/MM - Month Name/DD__Note-Name.md` (Obsidian Daily Notes plugin)
Inbox -> `_Inbox/` - These are files I need to work on
Bible Study Notebook -> `Bible Study Notebook/` - All study related notes are in here

##  Habits

- File Name -> `File Name.md`
- Dates -> `YYYY-MM-DD`
- Tags -> `#Root/Subject/Subset` (Tag Wrangler enforces tag hygiene)
  Examples: `#BSB/NT/Matthew_24v4-5`

## Configuration

### Templates

Templates live in `_Templates/`. Obsidian's core **Template** plugin.

### Plugins

Key plugins that affect how notes are written:

| Plugin            | Purpose                                                 |
| ----------------- | ------------------------------------------------------- |
| Tag Wrangler      | Tag hygiene — merges and cleans up tags                 |
| Properties (core) | YAML frontmatter support — use for metadata when needed |

### Appearance

A `hebrew-greek-font.css` snippet is installed for Hebrew/Greek typography.

### Links

- Use Obsidian wikilinks (`[[Note Name]]`) to link between notes.
- Use invisible Obsidian wikilinks (`[[Note Name|]]`) for hidden backlinks.

## Quick Start

This is an Obsidian vault. Open the vault folder in Obsidian to use it.

### Directory Structure

| Directory               | Purpose                                                              |
| ----------------------- | -------------------------------------------------------------------- |
| `Blog/`                 | Blog posts (editable)                                                |
| `_Inbox/`               | Inbox notes (editable)                                               |
| `Bible Study Notebook/` | Bible Study posts (editable)                                         |
| `_To Review/`           | Processed files to be reviewed for consistency, spelling and grammar |
| `.obsidian/`            | Obsidian app config (plugins, snippets, themes)                      |
| `.trash/`               | Deleted notes (Obsidian trash folder)                                |

### Workflow

1. Create new notes in `_Inbox/`
2. Once processed, move to `_To Review/`
3. Have AI validate against REVIEW_CHECKLIST.md
4. Then file in the appropriate folders
5. Use `Blog/` for dated blog entries
