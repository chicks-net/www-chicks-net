# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## About This Project

This is a Hugo-based static site for <https://www.chicks.net> built with the PaperMod theme. The site contains blog posts, links, and personal content for Christopher Hicks.

## Common Development Tasks

### Building and Development

- **Build site**: `just hugo` - Builds the site with `TZ=America/Los_Angeles`, manages backup directories (public.prev), and runs git stp. Use `just hugo force` to override if public.prev exists.
- **Development server**: `just server` - Runs Hugo development server at <http://localhost:1313>, automatically rebuilds site on exit
- **Open dev server**: `just see-server` - Opens browser and starts server
- **Hugo module maintenance**: `just hugo_mod_tidy` and `just hugo_mod_update`

### Content Creation

- **Create new post**: `just post <branchname>` - Creates new branch and post template in content/posts/
- **Create new branch**: `just branch <branchname>` - Creates timestamped feature branch
- **Extract hashtags**: `just hashtags <filename>` - Extracts tags/keywords as hashtags from post frontmatter
- **Tag optimization**: Use the `post-tagger` Claude agent (in `.claude/agents/`) to review and optimize tags across posts for consistency and discoverability
- **Monthly GitHub recap**: Use the `gh-recap` skill (in `.claude/skills/`) to draft a post summarizing a month of public GitHub activity — stats, releases, and notable PRs
- **Cover images**: Use the `cover-image` skill (in `.claude/skills/`) to generate a post cover with Spiral — saves the raw image and prompt in `originals/`, converts to WebP beside the post, and wires up front matter
- **Music video clips**: Use the `video-shot` skill (in `.claude/skills/`) to generate one clip of a music video from its shot list with Spiral — prices the run, saves it under `~/Movies/orion7_without_me/` as `C03-<slug>.fast-1.mp4`, and logs the cost to a ledger
- **Remove GPS data**: `just gps_rm <image>` - Strips GPS metadata from images before publishing
- **TSV to Markdown table**: `just tsv2md [file|-] [skip]` - Converts TSV (file or stdin) into a compact-style (MD060), markdownlint-clean table; `skip` drops leading lines before the header row. Pairs with `gog sheets get <id> '<Sheet>!A:G' --plain`

### Development Workflow

The project uses a streamlined git workflow with just commands:

1. **Start work**: `just branch <name>` or `just post <name>` (creates timestamped branches)
2. **Create PR**: `just pr` - Runs `just hugo` automatically via PR hook, pushes branch, creates PR with first commit message as title, then watches GHA checks and displays Copilot/Claude code review comments
3. **Update PR**: `just pr_update` - Updates PR description's Done section with current commits
4. **Add verification**: `just pr_verify` - Adds or appends to Verify section from stdin
5. **View PR**: `just prweb` - Opens PR in browser
6. **Merge**: `just merge` - Merges PR, deletes branch, returns to main
7. **Sync**: `just sync` - Returns to main branch and pulls latest

### Releases

- **Create release**: `just release v2026.10` - Creates a GitHub release with
  auto-generated notes; the tag push triggers
  [`.github/workflows/release.yml`](.github/workflows/release.yml), which
  bundles the rendered site (`public/`), signs it with cosign (keyless, via
  GitHub OIDC), and attaches the bundle, checksums, SBOM, and SLSA provenance
  to the release
- **Verify release**: `just verify-release [v2026.11]` - Verifies a release's
  cosign signature, SLSA provenance, GitHub attestations, and checksums
  (defaults to latest tag; see [SECURITY.md](.github/SECURITY.md) for manual
  verification steps)

### Code Quality

- **Markdown linting**: Run `markdownlint-cli2` (configured in `.markdownlint.yml`)
- **Shellcheck**: `just shellcheck` - Lints bash scripts embedded in justfiles
- **CUE verification**: `just cue-verify` - Validates `.repo.toml` against CUE schema (docs/repo-toml.cue)
- **Git workflow**: All branches are timestamped and prefixed with `chicks/` or `chicks/post/`
- **Content structure**: Posts go in `content/posts/`, use ISO date prefixes (YYYY-MM-DD format)

## Architecture

- **Hugo static site generator** with PaperMod theme imported as Go module
- **Theme partial overrides**: `layouts/partials/templates/opengraph.html` and
  `layouts/partials/cover.html` are local copies of PaperMod theme partials
  (the theme ships them under `layouts/_partials/`; the repo's old-style
  `layouts/partials/` path overrides them in the current Hugo setup). They do
  not receive theme updates automatically — manually diff them against the
  theme partials on PaperMod upgrades. `cover.html` deliberately differs
  from upstream by emitting relative URLs (`.RelPermalink`) so the Lighthouse
  CI audit serves the repo's own files; keep that substitution when syncing.
- **Content organization**:
  - `content/posts/` - Blog posts (many imported from LinkedIn)
  - `content/links/` - Links and bragging page
  - `content/intro/` - Introduction content
  - `content/reference/` - Reference documentation organized by topic
- **Just-based automation** with modular justfiles in `.just/` directory:
  - `.just/gh-process.just` - Git/GitHub workflow automation
  - `.just/hugo.just` - Hugo build and server commands (builds with Pacific timezone)
  - `.just/pr-hook.just` - Pre-PR automation (runs `just hugo`)
  - `.just/utility.just` - Utility functions (hashtags, GPS removal, date formatting)
  - `.just/shellcheck.just` - Shellcheck linting for justfile scripts
  - `.just/example.just` - Example recipes and color tests
- **Git-centric workflow** with GitHub CLI integration for PRs
- **Generated HTML** is in the `public/` directory and kept in sync with content changes (needed for current deployment strategy)
- **Custom Claude agent**: `post-tagger` agent for optimizing tags across posts (`.claude/agents/post-tagger.md`)
- **Custom Claude skill**: `gh-recap` skill for monthly GitHub recap posts (`.claude/skills/gh-recap/`), also readable by OpenCode
- **Custom Claude skill**: `cover-image` skill for Spiral-generated post covers (`.claude/skills/cover-image/`), also readable by OpenCode
- **Custom Claude skill**: `video-shot` skill for Spiral-generated music video clips (`.claude/skills/video-shot/`), also readable by OpenCode
- **Timezone handling**: Hugo builds use Pacific timezone (`TZ=America/Los_Angeles`) for consistent date rendering

## Key Files

- `hugo.toml` - Hugo configuration with theme and site settings
- `justfile` - Main automation commands, imports from `.just/`
- `.just/hugo.just` - Hugo-specific commands
- `.just/gh-process.just` - Git/GitHub workflow
- `go.mod` - Hugo module dependencies (primarily PaperMod theme)
- `.markdownlint.yml` - Markdown linting rules
- `.claude/agents/post-tagger.md` - Custom agent for tag optimization
- `.claude/skills/gh-recap/` - Skill for monthly GitHub recap posts (SKILL.md + scripts + references)
- `.claude/skills/cover-image/` - Skill for Spiral-generated post cover images
- `.claude/skills/video-shot/` - Skill for Spiral-generated music video clips (SKILL.md + scripts)
- `docs/repo-toml.cue` - CUE schema for `.repo.toml` validation
- `docs/openssf-badge-passing.md`, `docs/openssf-badge-silver.md` - Copy-paste
  companions for the OpenSSF Best Practices badge form; update them in the same
  PR when workflows, SECURITY.md, or governance change
- `docs/GOVERNANCE.md`, `docs/ROADMAP.md`, `docs/SECURITY_DESIGN.md` -
  Governance, roadmap, and architecture/assurance case cited by the badge guides
- `.github/CONTRIBUTING.md`, `.github/SUPPORT.md` - Contribution requirements,
  coding standards, testing policy, and support channels
- `.repo.toml` - Project metadata (validated by CUE via `just cue-verify`)

## Image Files

Original high-resolution image files should be kept in the repo even when they
aren't directly referenced by a page. These originals are the best source for
regenerating derived versions (resized, compressed, format-converted) in the
future, so don't delete or overwrite them when creating optimized variants.
Lower-resolution or generated copies may be cleaned up, but preserve the
highest-resolution original.

Keep originals somewhere Hugo does **not** publish. Files placed alongside a
post in `content/posts/` are copied into `public/` and served publicly, which
publishes multi-megabyte originals to the live site and bloats the repo. Store
high-res originals outside `content/` (for example under `assets/` or a separate
`originals/` directory), or exclude them from the build via `hugo.toml`. Only
the derived, optimized image referenced by the page should live next to the
post.

`images/badges/` holds README-only badge SVGs (e.g. the self-hosted ForTheBadge
`powered-by-electricity.svg`, saved when forthebadge.com shut down, with the
upstream MIT notice in `images/badges/LICENSE`). Top-level `images/` is not a
Hugo publish path, so these never reach the live site.

## Branch Naming

All branches follow the pattern `chicks/<timestamp>-<description>` or
`chicks/post/<timestamp>-<description>` for posts. Timestamps are in ISO date format (YYYY-MM-DD) using UTC.
