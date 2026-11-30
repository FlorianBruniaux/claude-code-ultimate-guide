# Community translations

You can translate the Claude Code Ultimate Guide into your language. Community translations live in your own repository, and this project links to them.

This repository maintains two languages only: English (canonical) and French. Please do not open a pull request that adds translated files or replaces the root `README.md`. A translated copy kept here would need an update for every English change, and nobody on this project could review it.

## 1. Create your edition

1. Fork this repository, or create your own, under your account. A name such as `claude-code-ultimate-guide-<language code>` helps readers find it.
2. Follow the licenses. The guide is under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/): credit Florian Bruniaux, link the original repository, say that you translated or adapted the content, and share your edition under the same license. Reusable templates are under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). Check the license files before redistributing mixed content.
3. Put this notice, in your language, near the top of your `README.md`:

   ```markdown
   > Unofficial community translation of the [Claude Code Ultimate Guide](https://github.com/FlorianBruniaux/claude-code-ultimate-guide) by Florian Bruniaux, maintained by <your name>. Not affiliated with Anthropic. The English edition is the reference.
   ```

You choose the scope. A partial translation is welcome when readers can see what it covers.

## 2. Record what you translated

Add a `TRANSLATION_STATUS.md` file at the root of your repository:

```markdown
# Translation status

- Language: <name and code>
- Maintainer: <GitHub account>
- Source commit: <full upstream commit SHA, or UNKNOWN>
- Source version: <content of the VERSION file at that commit, or UNKNOWN>
- Last synchronized with upstream: <YYYY-MM-DD>

| Source file | Translated file | State |
|---|---|---|
| guide/example.md | <path> | full / condensed / outdated |

Pages that are not listed are not translated.
```

The source commit is the upstream commit you translated from, not a commit of your own repository. Write `UNKNOWN` when you cannot establish it. Do not guess.

## 3. Keep the meaning

- **Mark condensed pages.** A page is `full` when it carries every section of its source. If you shorten or summarize it, mark it `condensed` and link to the English page.
- **Keep safety content.** Do not drop security warnings, permission notes, data loss warnings or prerequisites, even in a condensed page.
- **Keep pages consistent.** If a checklist refers to an exercise or a test, keep that exercise or test.
- **Keep technical text exact.** Leave commands, flags, file paths, configuration keys and identifiers unchanged. You can translate prose, code comments and sample prompts.
- **Keep facts as they are.** Do not change numbers, versions or recommendations. If the English source looks wrong or contradicts itself, [open an issue](https://github.com/FlorianBruniaux/claude-code-ultimate-guide/issues) here.
- **Label your additions.** Readers must be able to tell your own content, links and promotions apart from the translated text.

## 4. Get listed

[Open a community translation issue](https://github.com/FlorianBruniaux/claude-code-ultimate-guide/issues/new?template=community_translation.yml) with the link to your repository. No pull request is needed.

Before adding the link, the maintainer checks that the repository is public, and that the license, the attribution, the unofficial notice and `TRANSLATION_STATUS.md` are present. The check does not cover translation quality or accuracy.

An accepted edition gets a link in the [README](../README.md#languages-and-translations) and an entry in the [translation status page](../guide/core/translations.md), which records its source commit, coverage, lag and last review date. A listing is not an endorsement and does not make an edition official.

## 5. After listing

Update `TRANSLATION_STATUS.md` each time you synchronize. The status page can show your edition as behind the English source, and the recorded facts date from the last review shown there. Open an issue if your repository moves or if you stop maintaining it.

Editions listed before this page existed may not follow every rule above.
