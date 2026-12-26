# Project Governance

www-chicks-net is the source for my personal web site, so the governance
model is about as simple as they come: it's maintainer-led. Final decisions
on direction, content, scope, and merges rest with the project owner,
Christopher Hicks (@chicks-net).

That said, decisions happen in the open. Anyone can propose a change by
opening an issue or a pull request, and the discussion happens right there,
in public, before I accept or decline it. When I decline something, I try
to say why.

## Roles

- **Maintainer and project owner** (@chicks-net) writes the content, sets
  the roadmap and scope, reviews and merges pull requests, triages issues
  and security reports, keeps dependencies current, and cuts releases. Holds
  the admin role on the repository and is its code owner (see
  [CODEOWNERS](../.github/CODEOWNERS)).
- **Contributors** are anyone who files an issue or sends a pull request.
  Contributions follow the requirements in
  [CONTRIBUTING.md](../.github/CONTRIBUTING.md) and the
  [Code of Conduct](../CODE_OF_CONDUCT.md).
- **Automation**: Renovate and Dependabot propose dependency updates, and
  AI reviewers (Copilot and Claude) comment on pull requests. Automation
  only proposes and advises. A human merges.

## Decision disputes

Disagreements get worked out by discussion in the relevant issue or pull
request. If that doesn't produce agreement, the maintainer decides. It is
my name on the site, after all.

## Succession and continuity

The repository lives under the personal `chicks-net` GitHub account, and
right now that account is its only administrator. If I'm unable to continue:

- Nothing about operating the project requires secrets that live only on my
  laptop. Releases are scripted (`just release`), and release signing is
  keyless through Sigstore and GitHub OIDC, so there are no private signing
  keys to hand over.
- The rendered site lives in `public/` in this repository, so anyone with
  repository access has everything they need to redeploy it.

**Open item:** for that continuity to be real, a second person needs admin
access, either as a repository collaborator with the admin role or by moving
the repository into an organization with more than one owner. Until then,
this section describes the plan rather than the current state. See
[the silver badge guide](openssf-badge-silver.md#todo-access_continuity).
