# Contributing to www-chicks-net

This is the source for my personal web site, <https://www.chicks.net/>. It's
done in public on GitHub mostly because that's how I do everything, and
partly in the hope that the Hugo plumbing, `just` recipes, and CI setup are
useful to somebody else. Odds are good that nobody but me will ever send a
pull request here, but if you spot a typo, a dead link, or a broken page,
I'd genuinely appreciate hearing about it.

## Other docs

- [Code of Conduct](../CODE_OF_CONDUCT.md) (Contributor Covenant) covers base
  expectations for participation.
- [Security Policy](SECURITY.md) covers security-related reports. Please don't
  file those as public issues.
- [Support](SUPPORT.md) covers where to ask questions.
- [Governance](../docs/GOVERNANCE.md) covers who decides things (spoiler: me).

## Reporting problems

Please file a [GitHub issue](https://github.com/chicks-net/www-chicks-net/issues)
with a clear summary of the problem: the URL of the page, what you expected,
and what you got. Paste text rather than screenshots unless a screenshot is
the only way to show the problem (layout bugs, for example).

## Contributing changes

- Bigger changes should be discussed in an issue first, so nobody burns an
  afternoon on something I'd decline.
- Fork the repo, make a branch, commit with good commit messages, and open a
  pull request against `main`.
- Watch the GitHub Actions checks on your PR and fix anything they flag.

### Requirements for acceptable contributions

A pull request is ready to merge when:

1. **The site builds.** `hugo` (or `just hugo`) completes without errors, and
   the regenerated `public/` directory is committed alongside the source
   change. The deployment serves `public/` straight from the repo.
2. **CI is green.** Changes to `main` must go through a pull request, and
   the repository ruleset blocks merging until the gitleaks and markdownlint
   checks pass. The other checks aren't enforced by the ruleset, but PRs
   aren't merged with any of them red: actionlint, CUE validation of
   `.repo.toml`, checkov, CodeQL, dependency review, the image GPS check,
   and the PR title format check. When content, static files, or `public/`
   change, the Lighthouse CI audit also has to pass its performance and
   accessibility thresholds.
3. **Coding standards are followed** (see below).
4. **Images are clean.** New or changed images must have no GPS metadata
   (`just gps_rm <image>` strips it). High-resolution originals go under
   `originals/`, not beside the post.

## Coding standards

- **Markdown** must pass `markdownlint-cli2` using the repo's
  [`.markdownlint.yml`](../.markdownlint.yml). Use ATX headings and fenced
  code blocks with a language. Enforced in CI by
  [`markdownlint.yml`](workflows/markdownlint.yml).
- **Shell** (including bash embedded in `just` recipes) must pass
  [ShellCheck](https://www.shellcheck.net/). Run `just shellcheck`; the
  pre-commit hook also runs it.
- **GitHub Actions workflows** must pass
  [actionlint](https://github.com/rhysd/actionlint), pin third-party actions
  to a full commit SHA, and declare least-privilege `permissions:`. Enforced
  in CI by [`actionlint.yml`](workflows/actionlint.yml).
- **JavaScript** (the small amount under `static/js/`) is linted by ESLint
  via pre-commit and scanned by CodeQL.
- **Hugo templates** follow the conventions of the
  [PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme they
  override. Local copies of theme partials are documented in
  [CLAUDE.md](../CLAUDE.md).

The [pre-commit](https://pre-commit.com/) configuration in
[`.pre-commit-config.yaml`](../.pre-commit-config.yaml) runs gitleaks,
ShellCheck, ESLint, and whitespace fixers locally. Install it with
`pre-commit install`.

## Testing policy

A static site doesn't have unit tests in the usual sense. Its test suite is
the build plus the CI checks listed above, and **every change must pass that
suite before it is merged**. On top of that:

- **New functionality must come with a check that would catch it breaking.**
  A new shortcode or layout needs a page that exercises it, so the Hugo
  build and the Lighthouse audit cover it. A new `just` recipe that does
  real work should get a test recipe or fixture (like the images under
  [`docs/test-images/`](../docs/test-images/) that `gps_check` is tested
  against). New workflow logic should fail loudly in CI when it is wrong.
- **Bug fixes should add a regression check where one is practical**, such
  as a fixture, an extra Lighthouse URL, or a stricter assertion.

You can run the suite locally:

```bash
just hugo                   # build the site into public/
markdownlint-cli2           # lint all Markdown
just shellcheck             # lint bash in justfiles
just cue-verify             # validate .repo.toml against the CUE schema
pre-commit run --all-files  # gitleaks, ESLint, whitespace
just gps_check some.jpg     # look for GPS data in one image
```

## Development requirements

- [`hugo`](https://gohugo.io/) (extended edition)
- [`just`](https://just.systems/)
- [`gh`](https://cli.github.com/), the GitHub CLI
- `bash`, `git`, and Go (Hugo modules fetch the PaperMod theme through Go)
- Optional: `markdownlint-cli2`, `shellcheck`, `cue`, `pre-commit`, `exiftool`

## Development process

The [justfile](../justfile) holds all the snippets for building and
developing, so you don't have to remember them. The whole cycle runs from
the command line:

1. Starting from a fresh clone, run `just branch some-name` (or
   `just post some-name` for a new blog post).
2. Preview with `just server` at <http://localhost:1313/>.
3. Make your changes, and make sure the last commit message describes the
   overall purpose.
4. Run `just pr`. It rebuilds the site, pushes the branch, opens the PR, and
   watches the checks.
5. `just merge` squash-merges the PR, cleans up branches, and returns you to
   an up-to-date `main`.

Run `just` anywhere in the repo to see every recipe.
