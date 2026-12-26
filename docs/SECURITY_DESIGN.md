# Architecture and Security Assurance Case

This document describes how www-chicks-net is put together and argues that
it is reasonably secure for what it is: a personal static web site. It
serves as the architecture documentation and the assurance case for the
[OpenSSF Best Practices silver badge](openssf-badge-silver.md). The
operational policy (scope, reporting, release verification) lives in
[SECURITY.md](../.github/SECURITY.md).

## Architecture

```text
 author ──► content/ (Markdown) ─┐
            layouts/, static/  ──┼──► hugo (+ PaperMod via Go module) ──► public/
            hugo.toml, go.mod  ──┘                                          │
                                                                            ▼
              GitHub repo (main) ──► release.yml: tar public/, sign, attest
                                                                            │
                                     www.chicks.net web server ◄── deploy public/
                                                                            │
                                                         browser (HTTPS) ◄──┘
```

The major components:

- **Content** (`content/`): Markdown posts and pages with YAML front
  matter. This is where nearly all changes happen.
- **Presentation**: the [PaperMod](https://github.com/adityatelange/hugo-PaperMod)
  theme, imported as a Hugo/Go module pinned in `go.mod`/`go.sum`, plus a
  few local overrides and shortcodes in `layouts/`. The only first-party
  JavaScript is `static/js/emoji-copy.js`, which loads only on the emoji
  reference page.
- **Build**: [Hugo](https://gohugo.io/) renders everything into `public/`.
  The maintainer runs the build locally (`just hugo`) and commits the
  rendered output, so the files under review in a pull request are exactly
  the files that get served.
- **CI** (`.github/workflows/`): linting, static analysis, secret scanning,
  image metadata checks, Lighthouse audits, and the release pipeline.
- **Release**: `just release` tags `main`. The tag triggers `release.yml`,
  which builds a reproducible tarball of `public/` and signs and attests it
  (cosign keyless, SLSA provenance, GitHub attestations, SBOM).
- **Serving**: a plain web server hosts the contents of `public/` at
  <https://www.chicks.net/>. There's no application server, database,
  login, form handling, comment system, or user data.

## Trust boundaries

| # | Boundary | What crosses it | Main countermeasures |
| --- | --- | --- | --- |
| TB1 | Contributor ↔ repository | Pull requests from anyone | Changes reach `main` only through a PR, merged by the code owner; required gitleaks and markdownlint checks; CodeQL, checkov, actionlint, dependency review |
| TB2 | Upstream dependencies ↔ build | Hugo, the PaperMod module, GitHub Actions | `go.sum` hash-pins the theme; actions are pinned to full commit SHAs (except the SLSA generator, which has to be referenced by tag to verify); Renovate/Dependabot updates arrive as reviewable PRs; dependency review |
| TB3 | CI ↔ secrets/tokens | Workflow tokens | Per-job least-privilege `permissions:`; `harden-runner` in every workflow; `persist-credentials: false` on checkouts in the sensitive workflows; gitleaks |
| TB4 | Release ↔ consumers | The signed tarball | Keyless cosign signature, SLSA L3 provenance, GitHub attestation, checksums; tag must be reachable from `main` |
| TB5 | Site ↔ visitors | Static HTML/CSS/JS over HTTPS | No server-side code; Hugo escapes HTML by default; minimal first-party JS |

## Secure design principles

- **Economy of mechanism**: it's a static site. The best way to secure a
  login form, database, or server-side code is to not have one, and this
  project doesn't.
- **Least privilege**: workflows start from `permissions: {}` and each job
  asks for only what it needs. `id-token: write` is granted only to jobs
  that need an OIDC identity (release signing, Scorecard publishing, and
  the Claude actions' authentication), and only the release job gets
  `attestations: write`.
- **Fail-safe defaults**: Goldmark's `unsafe` rendering is left at its
  default of off, so raw HTML in Markdown is not passed through. The
  release workflow refuses to run for a tag that isn't on `main`. CI checks
  fail closed, so a failure blocks the merge instead of warning.
- **Complete mediation**: every change, including the maintainer's own, goes
  through a pull request and the same checks. Direct pushes and force
  pushes to `main` are blocked by repository rulesets.
- **Open design**: the whole site, its build, and its CI are public, and
  releases can be verified by anyone with standard, published tools.
- **Separation of privilege for releases**: signing identity comes from
  the GitHub OIDC token for the release workflow at a specific tag, not
  from a long-lived key that someone could steal.

## Common weaknesses and countermeasures

| Weakness | Applies? | Countermeasure |
| --- | --- | --- |
| Committed secrets (CWE-798) | Yes, the main real risk | gitleaks in CI (required check) and in pre-commit |
| Cross-site scripting (CWE-79) via content | Low | Hugo's contextual escaping; Goldmark `unsafe` off; CodeQL scans the JavaScript; only the maintainer merges |
| Privacy leaks via image metadata | Yes | `image-check.yml` fails PRs that add images with GPS data; `just gps_rm` strips it |
| Supply-chain compromise (theme, actions) | Yes | SHA-pinned actions, `go.sum`-pinned theme, reviewable update PRs, weekly Scorecard runs |
| Workflow injection and token abuse | Yes | actionlint, least-privilege permissions, `harden-runner` |
| Tampered release artifacts | Yes | cosign keyless signatures, SLSA provenance, attestations, reproducible tarball |
| Injection, memory safety, authentication, crypto misuse | No | No server-side code, no memory-unsafe code, no logins, and no first-party cryptography |

## Known gaps

These are tracked honestly rather than papered over:

- The web server is maintained outside this repository, and plain HTTP
  isn't yet redirected to HTTPS (`ssl-redir = false` in
  `.fini/hosting.toml`). HTTPS works, but it isn't enforced.
- Some pages embed third-party images (badges, contribution graphs) that
  the site doesn't control. Replacing them with self-hosted copies is on the
  [roadmap](ROADMAP.md).
- The bus factor is one. See [GOVERNANCE.md](GOVERNANCE.md).
