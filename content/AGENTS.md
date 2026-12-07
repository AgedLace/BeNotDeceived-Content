
## Description

This vault is where I would like to keep track of personal projects

## Where Things Live

Daily Notes -> `_Journal/YYYY/MM - Month Name` (Obsidian Daily Notes plugin)
Inbox -> `Inbox/`
Projects -> `Projects/`

##  Habits

- File Name -> `File_Name.md`
- Dates -> `YYYY-MM-DD`
- Tags -> `#Root/Subject/Subset` (Tag Wrangler enforces tag hygiene)
  Examples: `#Tech/Web/React`, `#Crafts/Woodworking/Joinery`

## Configuration

### Templates

Templates live in `_Templates/`. Use Obsidian's core **Template** plugin to apply them when creating new notes.

### Plugins

Key plugins that affect how notes are written:

| Plugin | Purpose |
|--------|---------|
| Dataview | Dynamic queries and data views in notes |
| Tag Wrangler | Tag hygiene — merges and cleans up tags |
| Properties (core) | YAML frontmatter support — use for metadata when needed |

### Appearance

A `hebrew-greek-font.css` snippet is installed for Hebrew/Greek typography.

### Links

Use Obsidian wikilinks (`[[Note Name]]`) to link between notes.

## Rules

### You Can Edit

- `_Journal/`
- `Inbox`

### Never Touch

- `Projects/`

## Quick Start

This is an Obsidian vault. Open the vault folder in Obsidian to use it.

### Directory Structure

| Directory               | Purpose                                                   |
| ----------------------- | --------------------------------------------------------- |
| `_Journal/`             | Daily notes (editable)                                    |
| `Inbox/`                | Inbox notes (editable)                                    |
| `Projects/`             | Project tracking (read-only)                              |
| `Projects/Crafts/`      | Craft-related projects (empty placeholder)                |
| `Projects/Programming/` | Programming projects (empty placeholder)                  |
| `Projects/Recipes/`     | Recipe projects (empty placeholder)                       |
| `Projects/Tech/`        | Tech projects (empty placeholder)                         |
| `.obsidian/`            | Obsidian app config (plugins, snippets, themes)           |
| `.trash/`               | Deleted notes (Obsidian trash folder)                     |
| `Daily/`                | Legacy folder — unused; daily notes now go to `_Journal/` |

### Workflow

1. Create new notes in `Inbox/` first, then file them appropriately
2. Use `_Journal/` for dated journal entries
3. Do not modify anything under `Projects/`