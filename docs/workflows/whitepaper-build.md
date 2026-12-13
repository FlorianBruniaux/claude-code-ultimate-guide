# Whitepaper & guide export build reference

Commands and stack details for generating PDFs, EPUBs, and recap cards from source `.qmd` files.

## Whitepaper generation (PDF + EPUB)

```bash
# --- PDF (default format: whitepaper-typst → Typst → PDF) ---

# Single file
cd whitepapers/fr && quarto render 00-introduction-serie.qmd

# All FR whitepapers
cd whitepapers/fr && quarto render *.qmd

# All EN whitepapers
cd whitepapers/en && quarto render *.qmd

# Preview with hot-reload
cd whitepapers/fr && quarto preview 00-introduction-serie.qmd

# Batch with error summary (loop)
cd whitepapers/fr && for f in *.qmd; do echo "→ $f" && quarto render "$f" 2>&1 | grep -E "(Output created|ERROR)"; done

# --- EPUB (format: epub → Pandoc → EPUB3) ---

# Single file
cd whitepapers/fr && quarto render 00-introduction-serie.qmd --to epub

# All EPUBs (FR + EN) → epub-output/{fr,en}/
cd whitepapers && ./render-epub.sh all
cd whitepapers && ./render-epub.sh fr   # French only
cd whitepapers && ./render-epub.sh en   # English only
```

**PDF stack**: Quarto → bundled Typst → PDF. Templates: `whitepapers/{fr,en}/_extensions/whitepaper/` for the whitepapers, `whitepapers/_extensions/whitepaper/` for the full guides, `whitepapers/_extensions/recap-card/` for the recap cards and `whitepapers/{fr,en}/_extensions/cheatsheet/` (identical copies) for the cheatsheets, all in the personal-brand layout (charcoal and ivory pages, orange accent) with Barlow Condensed and IBM Plex embedded from each extension's `fonts/` folder.

**EPUB stack**: Quarto → Pandoc → EPUB3. CSS: `whitepapers/epub-styles.css`, in the personal-brand palette of the PDFs, for light and dark pages. Filter: `whitepapers/epub.lua` converts the Typst recap sheets, unfolds `<details>` blocks and sets French guillemets. Fonts: the four TTF files of `_extensions/whitepaper/fonts/`, listed under `epub-fonts` in `whitepapers/{fr,en}/_quarto.yml` and in the full-guide wrappers; Pandoc stores them in `EPUB/fonts/`, so the stylesheet loads them from `../fonts/`. Cover: `scripts/render-publications.py` compiles the cover page of the Typst template to PNG for each source, so the EPUB and the PDF share one cover. A manual `quarto render --to epub` skips the filter and the cover, and keeps the generic `_extensions/whitepaper/assets/claude-code-ai-logo.jpg`.

**Available skill**: `/pdf-generator` for contextual help (YAML template, stack, troubleshooting).

**Whitepaper format**: use `--to whitepaper-typst` to select the project template. Recap cards and cheatsheets use their own formats.

## Recap cards (thematic memo sheets)

Printable A4 1-page sheets, midway between cheatsheet and whitepapers.

```bash
# Single card
cd whitepapers/recap-cards/fr && quarto render 01-commandes-essentielles.qmd --to recap-card-typst

# All FR cards (via script)
cd whitepapers/recap-cards && ./render-recap-cards.sh fr

# All cards (FR + EN)
cd whitepapers/recap-cards && ./render-recap-cards.sh all
```

**Stack**: `recap-card` extension (`whitepapers/_extensions/recap-card/`). Format `recap-card-typst`. Personal-brand layout of the whitepapers (charcoal header band, ivory page, orange accent), with Barlow Condensed and IBM Plex embedded from the extension's `fonts/` folder. A card must still fit one A4 page: the validator fails on a second page. The template balances the two columns and enlarges the content by up to 25% when the page has room. Set `max-zoom: 1` in the front matter when long words overflow narrow table cells, or insert a `#colbreak()` to choose the split yourself (this turns balancing and enlargement off).

**Sources**: `whitepapers/recap-cards/fr/*.qmd` (FR), `whitepapers/recap-cards/en/*.qmd` (EN).

**58 cards per language** in the Technical, Methodology, and Design series.

## Complete bilingual publication build

Run from the cloned repository root:

```bash
# Inventory only: 146 PDFs and 28 EPUB companions
python3 scripts/render-publications.py --list

# Build both languages; resume only when all recorded input/output hashes match
python3 scripts/render-publications.py --resume

# Check every output, source hash, one-page card, EPUB and PDF page boundary
python3 scripts/validate-publications.py

# Full guides only, using the same templates as the public downloads
python3 scripts/render-publications.py --collections guides

# A single language or collection
python3 scripts/render-publications.py --lang en --collections whitepapers cards
```

The complete catalog contains two full guides, 26 whitepapers, 116 recap cards,
and two daily cheatsheets. EPUB companions are generated for the guides and
whitepapers. Outputs, render logs, and `manifest.json` go to
`dist/publications/`, which is ignored by Git. The manifest records source and
output hashes; a successful render does not establish semantic accuracy.

Requirements: Python 3 and Quarto 1.10.18 or later with bundled Typst. The
whitepaper and full-guide extensions ship Barlow Condensed and IBM Plex in
their `fonts/` folders (`font-paths`); the recap-card extension carries its own
copy, and the cheatsheet extensions load the whitepaper `fonts/` folder next to
them. No system font is required. The extensions select native Typst syntax highlighting
(`syntax-highlighting: idiomatic`) to preserve code lines with the custom raw-text
styles. Quarto 1.9 changed the default highlighter; see its
[Typst documentation](https://quarto.org/docs/output-formats/typst.html). `pdfinfo`, when installed, also checks readability and
records page counts. The build runs independent sources concurrently, while
PDF and EPUB rendering of one source remains sequential.

The full-guide preprocessor removes the manual English or French table of
contents and internal anchor links before rendering. Quarto supplies the PDF
table of contents. Cross-references to internal Markdown anchors are plain text
in these exports.

`scripts/generate-guide-exports.sh` remains a legacy English Pandoc export.
Use `scripts/render-publications.py` for the styled public editions and CI.

## French translation freshness

`guide/ultimate-guide.fr.md` is maintained against the recorded English source.
The bilingual build refuses to render a stale French full guide. Before marking
a refresh complete, review the complete English delta, restore any missing
sections, preserve executable examples, and review the French prose. Structural
counts alone are insufficient.

```bash
# Only after the translation review and source commit are complete
python3 scripts/check-translations.py --update-local --record-french-refresh
python3 scripts/check-translations.py --check --require-current-maintained
python3 scripts/render-publications.py --collections guides --lang fr
```

The September 2026 refresh uses Codex workers. The existing
`scripts/translate-guide.py` is a separate legacy Anthropic API tool and is not
invoked by the build. Its presence does not select the model used by Codex.

Full-guide wrappers are `whitepapers/guide-export.qmd` and
`whitepapers/guide-export-fr.qmd`. Preprocessed Markdown is generated and ignored.
See [translation maintenance](translations.md) for the evidence registry.

## Typst templates: update the copy used by the source

The source locations currently use these templates:

| Source | Template |
| --- | --- |
| `whitepapers/fr/*.qmd` | `whitepapers/fr/_extensions/whitepaper/typst-template.typ` |
| `whitepapers/en/*.qmd` | `whitepapers/en/_extensions/whitepaper/typst-template.typ` |
| Full-guide wrappers in `whitepapers/` | `whitepapers/_extensions/whitepaper/typst-template.typ` |

Editing the root copy does not update the FR or EN copies. Review a shared fix
against all three templates, preserving their intended differences. The root
copy adds a `paper-label` front-matter field for the cover label ("Full guide",
"Guide complet") and draws the extra pictographs of the full guide. Do not
assume that a parent extension will be available after removing a local copy.

Recap cards use `whitepapers/_extensions/recap-card/`. Their FR and EN source
directories expose it through `_extensions` directory symlinks. Keep those
working links. The older `recap-card-template.typ` under the whitepaper extension
already differs from the dedicated card template; compare changes before
copying between them.

## Quarto/Typst troubleshooting

Record the installed toolchain before comparing results. Targeted reproductions
on Quarto 1.10.19, bundled Pandoc 3.10 and Typst 0.15.1 confirmed the cases below;
they do not validate the complete publication catalog.

```bash
quarto --version
quarto pandoc --version
quarto typst --version
```

### A list becomes part of its introductory paragraph

With the default Pandoc Markdown reader, list items immediately following a
paragraph without a blank line can remain inside that paragraph. Add a blank
line before the first bullet or checkbox in the source. This is a parsing issue,
not the normal tight-list representation (`BulletList` items containing `Plain`).

`scripts/render-publications.py` already selects
`markdown+lists_without_preceding_blankline`, and the full-guide preprocessor
already inserts separators. For a manual render, from the cloned repository
root:

```bash
cd whitepapers/fr
quarto render 00-introduction-serie.qmd --to whitepaper-typst \
  -M from:markdown+lists_without_preceding_blankline
```

The reader option is documented in the
[Pandoc manual](https://pandoc.org/MANUAL.html#extension-lists_without_preceding_blankline).
A Lua list filter cannot recover a list that the reader never parsed.

### A literal file mention becomes a citation in a callout title

A bare `@file` in the Markdown title becomes a citation and can fail Typst
compilation when there is no bibliography. Preserve file mentions as inline code:

```markdown
::: {.callout-note title="Memo `@file`"}

Callout content.

:::
```

This also works when the title is a heading inside the callout. A single
backslash before `@file` in the quoted `title` attribute did not prevent the
citation in the tested version. Keep genuine bibliography citations unchanged.

### A custom Typst format cannot load its template

`recap-card-typst` selects extension `recap-card` and base format `typst`.
With the default template, the two template-function partials used here are
`typst-template.typ` and `typst-show.typ`; arbitrary renamed partials were rejected.
Other supported partial slots exist, as described by
[Quarto's custom Typst formats](https://quarto.org/docs/output-formats/typst-custom.html).

Quarto expands the partials into the generated `.typ`. Do not add an import of
`typst-template.typ` inside `typst-show.typ` to connect those two files.
Imports of separate Typst libraries are a different case and need resolvable
resource paths. Keep these two partial files as regular files: a symlink for
`typst-template.typ` omitted its definition in the reproduction, although the
existing `_extensions` directory symlinks worked.

For a failing source, render with `--debug` in a scratch copy, inspect the
retained `.typ` and the complete compiler log, then rerun the publication
validator. Review font warnings too: compilation with fallback fonts does not
establish the intended typography or pagination.

## PDF deployment checklist: 3 files to update

When pushing updated PDFs to the landing/portfolio, **3 files must always be updated together**. Missing any one of them causes old files to be served.

| File | Repo | Role |
|------|------|------|
| `florian-portfolio/public/guides/` | portfolio | Physical PDF files, one per whitepaper and language, named `NN-name.lang.vX.Y.Z.<hash>.pdf` (for example `00-introduction-serie.fr.v3.44.1.<12 hex>.pdf`) |
| `landing/src/data/whitepapers-data.ts` | landing | Direct download buttons: per-whitepaper `hashedFileFr` and `hashedFileEn` (the file has no `const V`) |
| `florian-portfolio/api/guides.mjs` | portfolio | **Email links**: `GUIDE_MANIFEST` stable-ID → versioned filename |

**`guides.mjs` is the one that's easy to forget.** It controls what URL is sent by email when a user subscribes. Old links in emails redirect through `/api/guides?id=...`, so updating this file retroactively fixes all past email recipients too.

```bash
# Verify all 3 are in sync after an update (sibling checkouts, from the directory that holds them):
grep "08-agent-teams.en" claude-code-ultimate-guide-landing/src/data/whitepapers-data.ts   # hashedFileEn
grep "08-agent-teams.en" florian-portfolio/api/guides.mjs                                  # GUIDE_MANIFEST entry
ls florian-portfolio/public/guides/ | grep "08-agent-teams.en"                              # the file itself (older versions stay; the hashed name must be present)
# The three must name the same hashed filename. Repeat for every changed whitepaper and language.
```

## Ebook versioning

Each ebook has its own version, independent from the guide version.

**Two frontmatter fields**:
- `version: "3.30.0"` → guide version (synced via `./scripts/sync-version.sh`)
- `wp-version: "1.0.0"` → ebook version (bump manually)

**Update workflow**:
1. Bump `wp-version` in the `.qmd` frontmatter
2. Add an entry to `whitepapers/CHANGELOG.md`
3. Rebuild: `cd whitepapers/fr && quarto render XX.qmd --to whitepaper-typst`

**Semver convention**: MAJOR = structural rewrite, MINOR = new sections/angles, PATCH = minor fixes.
