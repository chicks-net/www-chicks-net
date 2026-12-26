# Filling Out the OpenSSF Best Practices Badge

<!-- Bare URLs are deliberate: the justifications are pasted into a plain-text form. -->
<!-- markdownlint-disable MD034 -->

This is a copy-paste companion for working through the badge form at
<https://www.bestpractices.dev/> for `chicks-net/www-chicks-net`. The
project isn't registered yet. Log in with the `chicks-net` GitHub account,
click **Get Your Badge Now!**, and enter
`https://github.com/chicks-net/www-chicks-net`. The site assigns a project
number. This doc and [the silver companion](openssf-badge-silver.md) use
`NNNNN` as a placeholder, so search and replace it once you have the real
one.

The goal here is the classic **passing** badge. The project page also shows
"Baseline Level 1/2/3" meters. That's a separate, newer OpenSSF Baseline
initiative and out of scope here.

The format is borrowed from the guides written for
[fini-net/gh-observer](https://github.com/fini-net/gh-observer/blob/main/docs/openssf-badge-passing.md),
[chicks-net/ctm](https://github.com/chicks-net/ctm/blob/main/docs/openssf-badge-passing.md),
and DNSControl. The twist this time is that www-chicks-net is a **static web
site**, not a program. There's no compiler, no unit tests, and no
cryptography of its own. So a lot of criteria that took real evidence for
the Go projects are honest N/A here, and the "test suite" is the Hugo build
plus the CI gates. The form allows this. Just don't stretch the
justifications past what the repo actually does.

With this doc in one window and the form in another, it should take under
an hour.

## How the form works

- Log in at <https://www.bestpractices.dev/> with the GitHub account that
  owns the project (`chicks-net`), open the project page, and click **Edit**.
- The passing tier has 67 criteria in six sections: Basics (13), Change
  Control (9), Reporting (8), Quality (13), Security (16), Analysis (8). The
  section counters (`0/13` and so on) show what's left.
- Each criterion takes one of four answers: **Met**, **Unmet**, **N/A**
  (where offered), or **Future**. To earn the badge, all MUST and MUST NOT
  criteria must be Met (or N/A where allowed), all SHOULD criteria Met *or*
  Unmet with a justification, and all SUGGESTED criteria answered.
- Criteria tagged **(URL)** need a URL *inside the justification text*,
  and the form won't accept Met without one. The paste-ready justifications
  below already end with the full URL, so paste the whole thing.
- The Evidence URL column uses `blob/main/...` as shorthand for
  `https://github.com/chicks-net/www-chicks-net/blob/main/...`.
- Save after each section. The form is long, and you don't want to learn
  what its session timeout feels like the hard way.
- The site auto-fills some answers from the repository. Check every one
  against this doc instead of trusting the robot.

## Quick facts for the General section

| Field | Answer |
| --- | --- |
| Human-readable name | `www-chicks-net` |
| Brief description | Source for <https://www.chicks.net/>, Christopher Hicks's personal web site: a Hugo static site with blog posts, links, and reference pages |
| Project URL | `https://www.chicks.net/` |
| VCS repository URL | `https://github.com/chicks-net/www-chicks-net` |
| License | `MIT` (pick it from the SPDX dropdown) |
| Implementation languages | `Markdown, Go templates (Hugo), JavaScript, Shell` |
| CPE name | Leave blank. There's no CPE entry. |

## Basics (13 criteria)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 1 | `description_good` (MUST) | Met | The README says what this is: the source for the www.chicks.net personal web site, built with Hugo and the PaperMod theme, plus the `just`-driven workflow used to maintain it. | `blob/main/README.md` |
| 2 | `interact` (MUST) | Met | The README links the issue tracker and the code of conduct. CONTRIBUTING.md covers how to report problems and contribute changes, SUPPORT.md covers getting help, and SECURITY.md covers private vulnerability reports. The site itself is "obtained" by visiting it, and the source and signed release bundles are on GitHub. | `blob/main/.github/CONTRIBUTING.md` |
| 3 | `contribution` (MUST) (URL) | Met | Contributions go through GitHub pull requests and issues. CONTRIBUTING.md documents the step-by-step process (fork, branch, PR, CI checks). Details: https://github.com/chicks-net/www-chicks-net/blob/main/.github/CONTRIBUTING.md | `blob/main/.github/CONTRIBUTING.md` |
| 4 | `contribution_requirements` (SHOULD) (URL) | Met | CONTRIBUTING.md's "Requirements for acceptable contributions" and "Coding standards" sections spell out what a mergeable PR needs: the site builds, CI is green, markdownlint/ShellCheck/actionlint are clean, and images carry no GPS metadata. Details: https://github.com/chicks-net/www-chicks-net/blob/main/.github/CONTRIBUTING.md | `blob/main/.github/CONTRIBUTING.md` |
| 5 | `floss_license` (MUST) | Met | Released under the MIT license, which is OSI-approved and FSF-free. The full text is in the top-level LICENSE file. | `blob/main/LICENSE` |
| 6 | `floss_license_osi` (SUGGESTED) | Met | MIT is approved by the Open Source Initiative. | `blob/main/LICENSE` |
| 7 | `license_location` (MUST) (URL) | Met | The license is a top-level file named LICENSE. Details: https://github.com/chicks-net/www-chicks-net/blob/main/LICENSE | `blob/main/LICENSE` |
| 8 | `documentation_basics` (MUST) | Met | The README and CONTRIBUTING.md cover what the project is, the tools it needs, how to build (`just hugo`) and preview (`just server`) the site, and the full development cycle. SECURITY.md covers scope and release verification. | `blob/main/.github/CONTRIBUTING.md` |
| 9 | `documentation_interface` (MUST) | Met | The external interface is the web site itself, plus the `just` recipes used to build and maintain it. The recipes are grouped and described in `just --list`, the development cycle is documented in the README and CONTRIBUTING.md, and the custom Hugo shortcodes are documented in docs/shortcodes.md. | `blob/main/docs/shortcodes.md` |
| 10 | `sites_https` (MUST) | Met | The project web site (<https://www.chicks.net/>), the repository, and the release downloads all support HTTPS. | `https://www.chicks.net/` |
| 11 | `discussion` (MUST) | Met | GitHub issues and pull requests: searchable, URL-addressable, open to new participants, and usable without proprietary client software. | `https://github.com/chicks-net/www-chicks-net/issues` |
| 12 | `english` (SHOULD) | Met | All documentation, content, and discussion are in English. | `blob/main/README.md` |
| 13 | `maintained` (MUST) | Met | Actively maintained since 2013: frequent commits, monthly-ish releases (eight CalVer releases in 2026), and continuous dependency updates through Renovate and Dependabot. | `https://github.com/chicks-net/www-chicks-net/commits/main/` |

## Change Control (9 criteria)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 14 | `repo_public` (MUST) | Met | The source repository is public. | `https://github.com/chicks-net/www-chicks-net` |
| 15 | `repo_track` (MUST) | Met | Git records what changed, who changed it, and when for every commit. | `https://github.com/chicks-net/www-chicks-net/commits/main/` |
| 16 | `repo_interim` (MUST) | Met | All work happens on public branches and pull requests that are squash-merged to `main`, so interim versions between releases are public. | `https://github.com/chicks-net/www-chicks-net/pulls?q=is%3Apr` |
| 17 | `repo_distributed` (SUGGESTED) | Met | The project uses git. | `https://github.com/chicks-net/www-chicks-net` |
| 18 | `version_unique` (MUST) | Met | Every release has a unique version identifier in the form of a CalVer git tag (`vYYYY.MM`, for example v2026.12). | `https://github.com/chicks-net/www-chicks-net/tags` |
| 19 | `version_semver` (SUGGESTED) | Unmet | The project uses calendar versioning (`vYYYY.MM`) instead of SemVer, on purpose. A web site has no API whose compatibility a major or minor version number could promise, so the release date is the useful identifier. | `https://github.com/chicks-net/www-chicks-net/tags` |
| 20 | `version_tags` (SUGGESTED) | Met | Each release is a git tag created by `just release`, and the tag push triggers the release workflow. | `https://github.com/chicks-net/www-chicks-net/tags` |
| 21 | `release_notes` (MUST) (URL) | Met | Every GitHub release has human-readable notes listing the merged pull requests, generated by `gh release create --generate-notes`. Details: https://github.com/chicks-net/www-chicks-net/releases | `https://github.com/chicks-net/www-chicks-net/releases` |
| 22 | `release_notes_vulns` (MUST, N/A) | N/A | No publicly known vulnerabilities have been fixed in any release, and the project has no CVE assignments. | `https://github.com/chicks-net/www-chicks-net/releases` |

## Reporting (8 criteria)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 23 | `report_process` (MUST) (URL) | Met | Bug reports go to the GitHub issue tracker, which has bug report and feature request templates. CONTRIBUTING.md and SUPPORT.md describe the process. Details: https://github.com/chicks-net/www-chicks-net/issues | `https://github.com/chicks-net/www-chicks-net/issues` |
| 24 | `report_tracker` (SHOULD) | Met | GitHub issues track individual problems, labeled by type, priority, and status. | `https://github.com/chicks-net/www-chicks-net/issues` |
| 25 | `report_responses` (MUST) | Met | The maintainer triages every issue. All issues to date were filed by the maintainer, so no outside bug reports have gone unacknowledged. | `https://github.com/chicks-net/www-chicks-net/issues?q=is%3Aissue` |
| 26 | `enhancement_responses` (SHOULD) | Met | Enhancement requests are triaged with priority labels, and declined ones are closed with an explanation. | `https://github.com/chicks-net/www-chicks-net/issues?q=is%3Aissue` |
| 27 | `report_archive` (MUST) (URL) | Met | Issues and pull requests are publicly archived and searchable. Details: https://github.com/chicks-net/www-chicks-net/issues?q= | `https://github.com/chicks-net/www-chicks-net/issues?q=` |
| 28 | `vulnerability_report_process` (MUST) (URL) | Met | SECURITY.md publishes how to report vulnerabilities. Details: https://github.com/chicks-net/www-chicks-net/blob/main/.github/SECURITY.md | `blob/main/.github/SECURITY.md` |
| 29 | `vulnerability_report_private` (MUST) (URL) | Met | SECURITY.md's "Reporting a Vulnerability" section gives a private email address and asks reporters not to open public issues. Details: https://github.com/chicks-net/www-chicks-net/blob/main/.github/SECURITY.md | `blob/main/.github/SECURITY.md` |
| 30 | `vulnerability_report_response` (MUST, N/A) | N/A | No vulnerability reports have been received in the last six months. SECURITY.md commits to acknowledging reports within 72 hours. | `blob/main/.github/SECURITY.md` |

## Quality (13 criteria)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 31 | `build` (MUST) | Met | `just hugo` (a wrapper around `hugo`) rebuilds the whole site from source into `public/`, and `just server` runs a live-reloading preview. Both are documented in CONTRIBUTING.md. | `blob/main/.just/hugo.just` |
| 32 | `build_common_tools` (SUGGESTED) | Met | Built with Hugo, a widely used FLOSS static site generator, with `just` for task automation. | `blob/main/hugo.toml` |
| 33 | `build_floss_tools` (SHOULD) | Met | The whole toolchain is FLOSS: Hugo, Go (for Hugo modules), just, git, and pre-commit. | `blob/main/go.mod` |
| 34 | `test` (MUST) | Met | For a static site, the automated test suite is the build plus CI checks: the Hugo build must succeed, Lighthouse CI audits representative pages against performance and accessibility thresholds, lychee checks links weekly, the image check rejects GPS metadata (with fixtures in docs/test-images), and markdownlint, ShellCheck, actionlint, and CUE validate the sources. All of it is FLOSS, and CONTRIBUTING.md documents how to run it locally. | `blob/main/.github/CONTRIBUTING.md` |
| 35 | `test_invocation` (SHOULD) | Met | Checks run with the standard commands for each tool (`hugo`, `markdownlint-cli2`, `pre-commit run --all-files`) or their `just` wrappers, as listed in CONTRIBUTING.md's "Testing policy" section. | `blob/main/.github/CONTRIBUTING.md` |
| 36 | `test_most` (SUGGESTED) | Met | Lighthouse CI audits the home page, the post list, a representative post, and the intro, links, brag, and reference pages, which covers every page template. Markdownlint covers all content, and the link check covers the whole rendered site. | `blob/main/.github/workflows/lighthouse.yml` |
| 37 | `test_continuous_integration` (SUGGESTED) | Met | GitHub Actions runs the checks on every pull request and push to `main`, plus a weekly scheduled link check. | `https://github.com/chicks-net/www-chicks-net/actions` |
| 38 | `test_policy` (MUST) | Met | CONTRIBUTING.md's "Testing policy" requires new functionality to come with a check that would catch it breaking, such as a page exercising a new shortcode, a test fixture for a new recipe, or a CI assertion. | `blob/main/.github/CONTRIBUTING.md` |
| 39 | `tests_are_added` (MUST) | Met | Recent changes added checks alongside the features they cover. The GPS-stripping workflow came with fixture images in docs/test-images, the Lighthouse audit gained per-page thresholds as pages were tuned, and the signed-release workflow came with `just verify-release`. | `blob/main/docs/test-images/README.md` |
| 40 | `tests_documented_added` (SUGGESTED) | Met | The policy for adding checks is written down in CONTRIBUTING.md. | `blob/main/.github/CONTRIBUTING.md` |
| 41 | `warnings` (MUST) | Met | Hugo reports build warnings and errors. Markdownlint, ShellCheck, actionlint, ESLint (pre-commit), and checkov act as the linters for each language in the repo. | `blob/main/.pre-commit-config.yaml` |
| 42 | `warnings_fixed` (MUST) | Met | The markdownlint and gitleaks checks are required by the repository ruleset, and the other linters run on every PR and are kept clean. Findings are fixed, or suppressed with a comment explaining why, as SECURITY.md describes. | `blob/main/.github/workflows/markdownlint.yml` |
| 43 | `warnings_strict` (SUGGESTED) | Met | markdownlint runs with an explicit project configuration, ShellCheck runs on all bash embedded in justfiles, and Lighthouse assertions fail the build instead of just warning, except for SEO, which only warns. | `blob/main/.markdownlint.yml` |

## Security (16 criteria)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 44 | `know_secure_design` (MUST) | Met | The maintainer wrote the architecture and assurance case in docs/SECURITY_DESIGN.md, covering trust boundaries and secure design principles. The repo applies them in least-privilege workflow permissions, SHA-pinned actions, and keyless signed releases. | `blob/main/docs/SECURITY_DESIGN.md` |
| 45 | `know_common_errors` (MUST) | Met | docs/SECURITY_DESIGN.md lists the weaknesses that matter for a static site and its CI (committed secrets, XSS through content, metadata privacy leaks, supply-chain and workflow-token abuse, tampered releases) along with the countermeasure for each. | `blob/main/docs/SECURITY_DESIGN.md` |
| 46 | `crypto_published` (MUST, N/A) | N/A | The site implements no cryptography of its own. TLS is handled by the web server and browsers, and release signing uses Sigstore cosign with published, standard algorithms. | `blob/main/.github/workflows/release.yml` |
| 47 | `crypto_call` (MUST, N/A) | N/A | No cryptographic functionality is implemented. Signing calls out to cosign, a FLOSS Sigstore tool. | `blob/main/.github/workflows/release.yml` |
| 48 | `crypto_floss` (MUST, N/A) | N/A | No cryptography is implemented. The tools used for signing and verification (cosign, slsa-verifier, sha256sum) are FLOSS. | `blob/main/.github/SECURITY.md` |
| 49 | `crypto_keylength` (MUST, N/A) | N/A | The project generates and manages no keys. Release signing is keyless through Sigstore, using short-lived ECDSA P-256 certificates. | (none) |
| 50 | `crypto_working` (MUST, N/A) | N/A | The site implements no cryptography, and release signing uses cosign with modern algorithms only. | (none) |
| 51 | `crypto_weaknesses` (SHOULD, N/A) | N/A | The site implements no cryptography that could depend on weak algorithms. | (none) |
| 52 | `crypto_pfs` (SHOULD, N/A) | N/A | The project implements no key agreement protocol. HTTPS is terminated by the hosting web server. | (none) |
| 53 | `crypto_password_storage` (MUST, N/A) | N/A | The site has no accounts, logins, or stored passwords. | (none) |
| 54 | `crypto_random` (MUST, N/A) | N/A | The project generates no keys or nonces. | (none) |
| 55 | `delivery_mitm` (MUST) | Met | The site is served over HTTPS, and the source and release bundles are delivered from GitHub over HTTPS. Release bundles also carry cosign signatures, SLSA provenance, and GitHub attestations. | `blob/main/.github/SECURITY.md` |
| 56 | `delivery_unsigned` (MUST NOT) | Met | Checksums are only published on the HTTPS GitHub releases page, next to cosign signature bundles and SLSA provenance. SECURITY.md documents how to verify them. | `blob/main/.github/SECURITY.md` |
| 57 | `vulnerabilities_fixed_60_days` (MUST) | Met | There are no publicly known, unpatched vulnerabilities of medium or higher severity in the project. | `https://github.com/chicks-net/www-chicks-net/security` |
| 58 | `vulnerabilities_critical_fixed` (SHOULD) | Met | None are known. Dependency updates arrive as Renovate and Dependabot PRs and are merged promptly, and SECURITY.md commits to acknowledging reports within 72 hours. | `blob/main/.github/SECURITY.md` |
| 59 | `no_leaked_credentials` (MUST NOT) | Met | gitleaks scans every push and pull request in CI (a required check) and runs as a pre-commit hook. No valid private credentials are in the repository. | `blob/main/.github/workflows/gitleaks.yml` |

## Analysis (8 criteria)

| # | Criterion (level) | Answer | Paste-ready justification | Evidence URL |
| --- | --- | --- | --- | --- |
| 60 | `static_analysis` (MUST) | Met | CodeQL analyzes the JavaScript on every push and PR to `main` and weekly. checkov scans configuration, actionlint checks the workflows, and ShellCheck and ESLint run through pre-commit. | `blob/main/.github/workflows/codeql.yml` |
| 61 | `static_analysis_common_vulnerabilities` (SUGGESTED) | Met | CodeQL's JavaScript security queries look for common vulnerability classes such as XSS and injection, mapped to CWEs. checkov looks for insecure configuration. | `blob/main/.github/workflows/codeql.yml` |
| 62 | `static_analysis_fixed` (MUST) | Met | CodeQL and checkov findings are triaged in GitHub code scanning, and no medium or higher severity exploitable findings are open. | `https://github.com/chicks-net/www-chicks-net/security/code-scanning` |
| 63 | `static_analysis_often` (SUGGESTED) | Met | Static analysis runs on every push and PR to `main`, plus weekly scheduled CodeQL and Scorecard runs. | `blob/main/.github/workflows/codeql.yml` |
| 64 | `dynamic_analysis` (SUGGESTED) | Met | Lighthouse CI loads the rendered pages in a real headless Chrome and asserts performance, accessibility, and best-practices scores on every PR that changes content. lychee crawls the rendered site weekly for broken links. | `blob/main/.github/workflows/lighthouse.yml` |
| 65 | `dynamic_analysis_unsafe` (SUGGESTED, N/A) | N/A | No memory-unsafe languages are used. The site is Markdown, Hugo templates, and a little browser JavaScript. | (none) |
| 66 | `dynamic_analysis_enable_assertions` (SUGGESTED) | Met | The Lighthouse runs enforce explicit score assertions (lighthouserc.json) that fail the job when a page regresses. | `blob/main/lighthouserc.json` |
| 67 | `dynamic_analysis_fixed` (MUST, N/A) | N/A | Dynamic analysis has found no exploitable vulnerabilities. Lighthouse and link-check findings are quality issues, and they're fixed or tracked as issues. | `https://github.com/chicks-net/www-chicks-net/issues` |

## Verify before you answer

The badge is self-certified, so honesty is the whole product. Spend a few
minutes on each of these before clicking:

- **13 `maintained`**: is there a release and commit activity within the
  last year? (Right now there are eight 2026 releases, so yes.)
- **25 `report_responses` / 26 `enhancement_responses`**: as of this
  writing all 75 issues were filed by the maintainer. If outside reports
  have shown up since, make sure most of them got a reply.
- **30 `vulnerability_report_response`**: N/A only holds if nobody has
  reported a vulnerability in the last six months.
- **57 `vulnerabilities_fixed_60_days`** and **62 `static_analysis_fixed`**:
  look at the
  [security overview](https://github.com/chicks-net/www-chicks-net/security)
  and [code scanning alerts](https://github.com/chicks-net/www-chicks-net/security/code-scanning)
  and make sure they're actually clean, including Dependabot alerts.
- **10 `sites_https`**: `curl -sI https://www.chicks.net/` should return
  200. (HTTP isn't redirected to HTTPS yet. See below.)

## Fix these before you submit

One repo blemish touches criteria in this form:

- **HTTP to HTTPS redirect.** `.fini/hosting.toml` still has
  `ssl-redir = false`. The criterion only requires that HTTPS be
  *supported*, which it is, so this isn't a blocker. But turning on the
  redirect is the obvious next step, and silver's `crypto_used_network`
  and the "Known gaps" list in SECURITY_DESIGN.md would both read better
  for it.

Don't cite the Claude or Copilot review workflows as evidence anywhere. They
advise, they don't gate. Cite the checks that actually block or are kept
green: gitleaks and markdownlint (required by the ruleset), plus CodeQL,
checkov, actionlint, CUE, the image check, and Lighthouse.

## After you submit

- All six section counters should read full, and the project page should
  flip to "passing".
- Add the badge next to the Scorecard badge at the top of the README:
  `[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/NNNNN/badge)](https://www.bestpractices.dev/projects/NNNNN)`.
  There's a commented-out placeholder waiting for it.
- Add the project to the OpenSSF section of `content/links/brag.md` if you
  want to show off. (You do.)
- The badge is a snapshot, not a one-time event. Revisit the form if a CVE
  is ever assigned (criterion 22 stops being N/A), if vulnerability reports
  start arriving (criterion 30 stops being N/A), or if the site gains
  anything server-side, which would bring most of the Security section back
  into play.
