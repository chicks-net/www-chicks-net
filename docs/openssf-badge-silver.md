# Filling Out the OpenSSF Best Practices Silver Badge

<!-- Bare URLs are deliberate: the justifications are pasted into a plain-text form. -->
<!-- markdownlint-disable MD034 -->

This is the silver-tier companion to
[the passing-badge guide](openssf-badge-passing.md). It uses the same
copy-paste format and targets `https://www.bestpractices.dev/projects/NNNNN`.
Silver's first criterion, `achieve_passing`, means none of this counts until
passing is done, so finish that first.

Silver shows **55 criteria**. Eight of them repeat passing-tier criteria or
are satisfied by passing itself, and the form carries them over:
`achieve_passing`, `contribution_requirements`, `report_tracker`,
`tests_documented_added`, `warnings_strict`, `crypto_weaknesses`,
`static_analysis_common_vulnerabilities`, `dynamic_analysis_unsafe`. **Don't
re-enter those.** This doc covers the remaining 47.

Where passing was mostly "paste evidence for what the repo already does,"
silver has teeth. For a static personal site, the honest picture is:

- The documents silver requires (governance, roadmap, architecture,
  assurance case, coding standards, vulnerability response process) landed
  in the same pull request as this guide, so their URLs are real.
- **One MUST fails today on substance, not paperwork:** `access_continuity`.
  The repo lives under a personal account with exactly one admin. See
  [the TODO section](#todo-access_continuity).
- **One MUST needs a decision:** `test_statement_coverage80`. The site's
  only first-party program code is one small JavaScript file with no tests,
  and JavaScript has FLOSS coverage tools, so a straight N/A is a stretch.
  See [the coverage section](#the-coverage-question).
- **One SHOULD is Unmet until the web server changes:** `crypto_used_network`,
  because plain HTTP isn't redirected to HTTPS yet.
- Nearly everything else is an honest Met or N/A. A static site with no
  logins, no server-side code, and no cryptography of its own gets to say
  N/A a lot.

## How the silver form is organized

The form inherits the passing-tier answers, so you'll see the same six
sections with bigger denominators: Basics (17), Change Control (1),
Reporting (3), Quality (19), Security (13), Analysis (2). The answer rules
are the same as passing. Save after each section.

Criteria tagged **(URL)** need a full URL *inside the justification text*,
and the paste-ready text below includes one. `blob/main/...` in the Evidence
column is shorthand for
`https://github.com/chicks-net/www-chicks-net/blob/main/...`.

Many silver criteria are **conditional MUSTs** ("MUST, if X") that offer N/A
when X doesn't apply. N/A is a scored answer, not a dodge.

## Artifacts this guide relies on

All of these exist on `main` (they shipped with this guide). Re-read each
before submitting to make sure it still says what the form claims:

| Artifact | Covers |
| --- | --- |
| [`docs/GOVERNANCE.md`](GOVERNANCE.md) | `governance`, `roles_responsibilities`, `access_continuity`, `bus_factor` |
| [`docs/ROADMAP.md`](ROADMAP.md) | `documentation_roadmap` |
| [`docs/SECURITY_DESIGN.md`](SECURITY_DESIGN.md) | `documentation_architecture`, `documentation_security`, `implement_secure_design`, `assurance_case` |
| [`.github/CONTRIBUTING.md`](../.github/CONTRIBUTING.md) | `coding_standards`, `coding_standards_enforced`, `test_policy_mandated`, `installation_development_quick` |
| [`.github/SECURITY.md`](../.github/SECURITY.md) "What happens after you report" | `vulnerability_response_process`, `vulnerability_report_credit` |
| [`CODE_OF_CONDUCT.md`](../CODE_OF_CONDUCT.md) | `code_of_conduct` |

## The coverage question

`test_statement_coverage80` says the test suite MUST reach 80% statement
coverage *if there is at least one FLOSS tool that can measure it in the
selected language*. Here's how that breaks down:

- **Markdown content and Hugo templates**: there's no statement-coverage
  tool for either, so N/A is honest for those.
- **`static/js/emoji-copy.js`**: this is real program code (about 200 lines
  of clipboard and accessibility handling on the emoji reference page), and
  JavaScript has FLOSS coverage tools such as c8 and Istanbul. It has no
  tests today.

Two honest ways through, in order of preference:

1. **Add tests (recommended, and it's small).** Add a `node --test` suite
   using jsdom that loads the file on a fake `/reference/emoji/` page and
   exercises the click, keyboard, success, and failure paths. Measure it
   with `c8`, wire it into CI, and answer **Met** with the number. With one
   file, 80% is a single sitting of work, not a long project.
2. **Answer N/A and argue scope.** Treat the JavaScript as a progressive
   enhancement on a single reference page, not part of the project's
   primary output, which is static HTML. This is defensible but weaker.
   If you go this way, say plainly in the justification that the JS is
   untested, rather than letting "no tool exists" imply something that
   isn't true.

The row in the Quality table is written for option 1. Swap in the option 2
text if needed.

## Per-criterion answers

Same conventions as the passing guide. Skip anything listed as carried over
at the top of this doc.

### Basics (15 remaining)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 1 | `dco` (SHOULD) (URL) | **Unmet, with justification** | The project doesn't require a DCO sign-off. It's a single-maintainer personal site where essentially every non-bot commit comes from the copyright holder, and contributions are accepted under the repository's MIT license as described in https://github.com/chicks-net/www-chicks-net/blob/main/.github/CONTRIBUTING.md. A DCO requirement will be added if outside contributions start arriving. | `blob/main/.github/CONTRIBUTING.md` |
| 2 | `governance` (MUST) (URL) | Met | Governance is documented at https://github.com/chicks-net/www-chicks-net/blob/main/docs/GOVERNANCE.md: a maintainer-led model, with open discussion in issues and PRs and the maintainer as final decider. | `blob/main/docs/GOVERNANCE.md` |
| 3 | `code_of_conduct` (MUST) (URL) | Met | The project adopts the Contributor Covenant: https://github.com/chicks-net/www-chicks-net/blob/main/CODE_OF_CONDUCT.md | `blob/main/CODE_OF_CONDUCT.md` |
| 4 | `roles_responsibilities` (MUST) (URL) | Met | Roles (maintainer, contributors, automation) and their responsibilities are documented in the Roles section of https://github.com/chicks-net/www-chicks-net/blob/main/docs/GOVERNANCE.md. Governance and roles share one document, which the criterion allows. | `blob/main/docs/GOVERNANCE.md` |
| 5 | `access_continuity` (MUST) | **TODO** | See [the dedicated section below](#todo-access_continuity). It depends on adding a second admin, not on any file in the repo. | (see below) |
| 6 | `bus_factor` (SHOULD) (URL) | **Unmet, with justification** | The bus factor is 1. It's a personal web site, and one maintainer writes essentially all non-automated commits. This is acknowledged rather than papered over, and the succession plan is documented at https://github.com/chicks-net/www-chicks-net/blob/main/docs/GOVERNANCE.md | `blob/main/docs/GOVERNANCE.md` |
| 7 | `documentation_roadmap` (MUST) (URL) | Met | The roadmap for the next year (in scope, out of scope, maintenance) is at https://github.com/chicks-net/www-chicks-net/blob/main/docs/ROADMAP.md | `blob/main/docs/ROADMAP.md` |
| 8 | `documentation_architecture` (MUST) (URL) | Met | The architecture (content, theme and presentation, build, CI, release, and serving, and how they connect) is documented at https://github.com/chicks-net/www-chicks-net/blob/main/docs/SECURITY_DESIGN.md | `blob/main/docs/SECURITY_DESIGN.md` |
| 9 | `documentation_security` (MUST) (URL) | Met | What users can and can't expect is in https://github.com/chicks-net/www-chicks-net/blob/main/.github/SECURITY.md (scope, automated checks, release verification, reporting and response) and https://github.com/chicks-net/www-chicks-net/blob/main/docs/SECURITY_DESIGN.md (trust boundaries, countermeasures, and known gaps). | `blob/main/.github/SECURITY.md` |
| 10 | `documentation_quick_start` (MUST) (URL) | Met | For readers, the quick start is visiting https://www.chicks.net/. For contributors, the Development process section of https://github.com/chicks-net/www-chicks-net/blob/main/.github/CONTRIBUTING.md goes from clone to a live local preview with `just server` in a couple of commands. | `blob/main/.github/CONTRIBUTING.md` |
| 11 | `documentation_current` (MUST) | Met | Documentation is updated in the same PRs as the changes it describes. CLAUDE.md, the README, and SECURITY.md are kept current, and known defects (for example stale example release tags) are fixed when found. | `blob/main/README.md` |
| 12 | `documentation_achievements` (MUST) (URL) | Met (once the badge is added) | The README front page shows the OpenSSF Scorecard and OpenSSF Best Practices badges, each linked to its project page: https://github.com/chicks-net/www-chicks-net/blob/main/README.md | `blob/main/README.md` |
| 13 | `accessibility_best_practices` (SHOULD) | Met | Lighthouse CI enforces an accessibility score of at least 0.9 on every audited page and fails PRs that regress. The emoji copy feature uses ARIA live regions and keyboard handlers. Remaining work, such as alt text for every cover image, is tracked in public issues. | `blob/main/lighthouserc.json` |
| 14 | `internationalization` (SHOULD) | **Unmet, with justification** | This is one person's English-language personal site. Translating it isn't planned and is listed as out of scope in the roadmap. Hugo does support i18n if that ever changes. | `blob/main/docs/ROADMAP.md` |
| 15 | `sites_password_security` (MUST) | N/A | The project sites (www.chicks.net and GitHub) store no project-managed passwords. The site has no logins, and GitHub handles authentication for the repository. | (none) |

### Change Control (1 remaining)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 16 | `maintenance_or_update` (MUST) | Met | Visitors always get the current version, since there's nothing to upgrade. Release bundles are self-contained tarballs of the rendered site, so moving to a newer one is a straight replacement with no migration. SECURITY.md states that only the latest `main` is supported. | `blob/main/.github/SECURITY.md` |

### Reporting (2 remaining)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 17 | `vulnerability_report_credit` (MUST) (URL) | N/A | No vulnerability reports have been resolved in the last 12 months. The policy of crediting reporters is in the "What happens after you report" section of https://github.com/chicks-net/www-chicks-net/blob/main/.github/SECURITY.md | `blob/main/.github/SECURITY.md` |
| 18 | `vulnerability_response_process` (MUST) (URL) | Met | The response process (acknowledge within 72 hours, assess scope, fix and revoke exposed secrets, disclose with credit) is documented at https://github.com/chicks-net/www-chicks-net/blob/main/.github/SECURITY.md | `blob/main/.github/SECURITY.md` |

### Quality (17 remaining)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 19 | `coding_standards` (MUST) (URL) | Met | The coding standards are in the "Coding standards" section of https://github.com/chicks-net/www-chicks-net/blob/main/.github/CONTRIBUTING.md: markdownlint rules for Markdown, ShellCheck for shell, actionlint plus SHA pinning and least privilege for workflows, ESLint for JavaScript, and PaperMod conventions for templates. | `blob/main/.github/CONTRIBUTING.md` |
| 20 | `coding_standards_enforced` (MUST) | Met | Enforcement is automated. markdownlint is a required status check in the repository ruleset, actionlint runs in CI on workflow changes, and ShellCheck and ESLint run through pre-commit. | `blob/main/.github/workflows/markdownlint.yml` |
| 21 | `build_standard_variables` (MUST) | N/A | The project produces no native binaries. Hugo renders static files, so there's no compiler or linker to pass CC/CFLAGS/LDFLAGS to. | (none) |
| 22 | `build_preserve_debug` (SHOULD) | N/A | No binaries are produced, so there's no debugging information to preserve. | (none) |
| 23 | `build_non_recursive` (MUST NOT) | Met | The build is a single `hugo` invocation that resolves the whole content tree and module graph itself. There's no recursive make. | `blob/main/.just/hugo.just` |
| 24 | `build_repeatable` (MUST) | Met | The release artifact is a tarball of the committed `public/` directory, built reproducibly with sorted entries, mtime pinned to the tagged commit, root ownership, and timestamp-free gzip. Anyone can rebuild it from the tag and compare hashes byte for byte, as described in release.yml. | `blob/main/.github/workflows/release.yml` |
| 25 | `test_statement_coverage80` (MUST) | **Decide first** | (Option 1, after adding tests) The only first-party program code is static/js/emoji-copy.js, whose `node --test` suite reaches NN% statement coverage measured with c8 and runs in CI. Markdown content and Hugo templates have no statement-coverage tooling. | (test workflow URL) |
| 26 | `installation_common` (MUST) | Met | Visitors install nothing. For anyone hosting a copy, a release bundle installs by extracting the tarball into a web root with standard `tar` and uninstalls by deleting that directory. | `https://github.com/chicks-net/www-chicks-net/releases` |
| 27 | `installation_standard_variables` (MUST) | N/A | There's no install step that writes to system locations, so DESTDIR and similar variables don't apply. | (none) |
| 28 | `installation_development_quick` (MUST) | Met | Install hugo and just, then `git clone` and `just server`, and you have a running local copy. CONTRIBUTING.md lists the requirements and steps. | `blob/main/.github/CONTRIBUTING.md` |
| 29 | `external_dependencies` (MUST) (URL) | Met | The theme dependency is declared in go.mod and go.sum (Hugo modules), which is computer-processable: https://github.com/chicks-net/www-chicks-net/blob/main/go.mod. Tool requirements are listed in CONTRIBUTING.md, and CI action versions are pinned in the workflow files. | `blob/main/go.mod` |
| 30 | `dependency_monitoring` (MUST) | Met | Renovate and Dependabot watch the Hugo module and every GitHub Action. dependency-review checks every PR, and OpenSSF Scorecard runs weekly. Update PRs are reviewed and merged continuously, often several a week. | `blob/main/.github/renovate.json` |
| 31 | `updateable_reused_components` (MUST) | Met | PaperMod is consumed as a Hugo module, not a vendored copy, so updates are one `just hugo_mod_update`. The two theme partials overridden locally are documented in CLAUDE.md along with the procedure for diffing them against upstream on each theme upgrade. | `blob/main/CLAUDE.md` |
| 32 | `interfaces_current` (SHOULD) | Met | Hugo, the theme, and every Action are kept on current releases through Renovate and Dependabot, and the Hugo build currently runs with no deprecation warnings. | `blob/main/.github/renovate.json` |
| 33 | `automated_integration_testing` (MUST) | Met | Every PR and every push to `main` runs the CI suite (markdownlint, gitleaks, CodeQL, checkov, actionlint, CUE, image check, and Lighthouse when content changes), and results are reported on each commit. | `https://github.com/chicks-net/www-chicks-net/actions` |
| 34 | `regression_tests_added50` (MUST) | **Verify, then Met** | Audit before answering. See [Pre-checks](#pre-checks-only-you-can-do). | (none) |
| 35 | `test_policy_mandated` (MUST) | Met | The policy is written in the "Testing policy" section of CONTRIBUTING.md: changes must pass the suite, and new functionality must come with a check that would catch it breaking. | `blob/main/.github/CONTRIBUTING.md` |

### Security (12 remaining)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 36 | `implement_secure_design` (MUST) | Met | The "Secure design principles" section of SECURITY_DESIGN.md maps each principle to the implementation: economy of mechanism (static site, no server code), least privilege (per-job workflow permissions), fail-safe defaults (raw HTML disabled, releases refuse tags not on `main`), complete mediation (every change goes through a PR and the same checks), and open design. | `blob/main/docs/SECURITY_DESIGN.md` |
| 37 | `crypto_algorithm_agility` (SHOULD) | N/A | The project implements no cryptography. Release signing uses cosign, whose algorithm choices are Sigstore's. | (none) |
| 38 | `crypto_credential_agility` (MUST) | N/A | The project stores and uses no credentials. CI tokens are short-lived GitHub-issued tokens, and release signing is keyless. | (none) |
| 39 | `crypto_used_network` (SHOULD) | **Unmet until the redirect is on** | The site is available over HTTPS, but plain HTTP is still served rather than redirected (`ssl-redir = false` in .fini/hosting.toml). Turning on the redirect flips this to Met. Repository and release traffic is HTTPS-only through GitHub. | `blob/main/.fini/hosting.toml` |
| 40 | `crypto_tls12` (SHOULD) | Met | www.chicks.net negotiates TLS 1.2 with ECDHE and AES-GCM. GitHub serves the repository and releases over TLS 1.2 or later. | `https://www.chicks.net/` |
| 41 | `crypto_certificate_verification` (MUST) | N/A | The site makes no outgoing TLS connections. It's static files served to browsers, which do their own verification. | (none) |
| 42 | `crypto_verification_private` (MUST) | N/A | The project sends no private information over TLS connections it initiates. | (none) |
| 43 | `signed_releases` (MUST) | Met | Every release since v2026.11 is signed with Sigstore keyless cosign and carries SLSA provenance and a GitHub attestation. SECURITY.md documents how to get the verification material and verify, and `just verify-release` automates it. No private signing key exists to leak. | `blob/main/.github/SECURITY.md` |
| 44 | `version_tags_signed` (SUGGESTED) | **Future** | Release tags are lightweight tags on commits that GitHub signs at merge time. The tags themselves aren't signed, but the release artifacts are (see `signed_releases`). Signing tags is a reasonable future step. | (none) |
| 45 | `input_validation` (MUST) | N/A | The site accepts no input from untrusted sources. There are no forms, query parameters, or server-side code, and the only first-party JavaScript reads nothing but the page's own DOM on click. | (none) |
| 46 | `hardening` (SHOULD) | Met | Hardening is applied where the attack surface is, which is the build and release pipeline: harden-runner on every workflow, least-privilege tokens, SHA-pinned actions, a release workflow that rejects tags not on `main`, and gitleaks as a required check. The site itself has no server-side code to harden. | `blob/main/docs/SECURITY_DESIGN.md` |
| 47 | `assurance_case` (MUST) (URL) | Met | The assurance case is https://github.com/chicks-net/www-chicks-net/blob/main/docs/SECURITY_DESIGN.md. It contains the threat picture and trust boundaries (TB1 to TB5, each with countermeasures), the argument that secure design principles are applied, a table of common weaknesses and their countermeasures, and the known gaps. | `blob/main/docs/SECURITY_DESIGN.md` |

### Analysis (0 remaining)

Complete. Both criteria carry over as Met.

## TODO: `access_continuity`

This MUST has no N/A. The claim it needs: if the maintainer is hit by a bus,
someone else can create and close issues, accept changes, and publish
releases **within a week**. Today the repository lives under the personal
`chicks-net` account, and `chicks-net` is its only admin:

```bash
gh api repos/chicks-net/www-chicks-net/collaborators --jq '.[] | {login, role_name}'
```

Two ways to fix it:

1. **Add a trusted collaborator with the admin role** on the repository.
   This is cheap, reversible, and keeps the URL.
2. **Transfer the repository into an organization with multiple owners**
   (fini-net, for example). This is more durable, but it changes the
   repository URL, and every guide, badge, and `just` recipe that names
   `chicks-net/www-chicks-net` would need updating.

Then confirm the other half of the claim: whoever takes over needs a way to
*deploy*, not just merge. Releases are scripted and keyless, so GitHub
access covers that. The web server lives outside this repo, though, so make
sure the successor can reach it or knows who can.

Once that's done, update the "Succession and continuity" section of
GOVERNANCE.md to drop the "Open item," and answer **Met** with:

> The repository has a second administrator (or lives in an organization
> with multiple owners), so someone other than the maintainer can manage
> issues, merge changes, and publish releases within a week. Releases are
> fully scripted and signing is keyless through Sigstore and GitHub OIDC,
> so no private keys need to be handed over. Succession is documented at
> https://github.com/chicks-net/www-chicks-net/blob/main/docs/GOVERNANCE.md

## Pre-checks only you can do

- **34 `regression_tests_added50`**: the criterion asks whether at least
  half of the bugs fixed in the last six months got a regression test. For
  this repo, a lot of "fixes" are typo and content fixes, where there's
  nothing to test, so focus on the technical ones: workflow, Lighthouse,
  recipe, and template fixes. List them with
  `gh pr list --state merged --search "fix in:title merged:>=$(date -v-6m +%F)"`
  and check whether each added a fixture, assertion, or CI check. Answer
  honestly. If it's under half, Unmet blocks silver, so the fix is to start
  adding regression checks, not to fudge the count.
- **11 `documentation_current`**: read through the README, CONTRIBUTING.md,
  and CLAUDE.md once for drift.
- **25 `test_statement_coverage80`**: pick an option in
  [the coverage section](#the-coverage-question) and do it.
- **40 `crypto_tls12`**: re-check what the server negotiates
  (`openssl s_client -connect www.chicks.net:443 -tls1_2`) right before you
  answer. It's outside this repo and could change.
- **5 `access_continuity`**: see the TODO section above.

## After you submit

- The section counters should read full, and the project page flips from
  "passing" to "silver" once every MUST is Met.
- The badge image updates to show the new level, with no README change
  needed.
- Revisit triggers for this tier: a resolved vulnerability report makes
  `vulnerability_report_credit` apply; if the second admin goes away,
  `access_continuity` needs re-confirming; if the JavaScript grows,
  coverage needs to keep up; and any server-side feature brings
  `input_validation` and the crypto criteria back into play.
- Gold exists, but one thing at a time. Gold requires multi-person review,
  which a one-person site doesn't have.
