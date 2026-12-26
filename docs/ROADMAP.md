# Roadmap

This is a best-effort statement of where the site is headed over the next
year. It's not a commitment. Things will land out of order, and some will
quietly fall off. The real, living version of this is the
[issue list](https://github.com/chicks-net/www-chicks-net/issues), which
moves at a glacial yet humane speed.

## In scope

- **Keep writing.** New posts, monthly GitHub recaps, and the occasional
  reference page.
- **Performance and accessibility.** Keep every audited page above the
  Lighthouse CI thresholds, finish alt text and captions for cover images,
  and fix the `/links/brag/` performance exception so it can be removed.
- **Fewer third-party dependencies.** Replace externally hosted widgets
  (for example metrics.lecoq.io) with self-hosted or build-time
  equivalents.
- **Supply-chain hygiene.** Keep the OpenSSF Scorecard score up, keep
  signed and attested releases, and earn and maintain the OpenSSF Best
  Practices badge (see the [passing](openssf-badge-passing.md) and
  [silver](openssf-badge-silver.md) guides).
- **Keep up with Hugo and PaperMod**, including re-syncing the locally
  overridden theme partials when the theme changes.

## Out of scope (for now)

- Comments, accounts, or any other server-side functionality. This stays a
  static site.
- Translations. The site is written in English.

## Maintenance

Dependency updates (Renovate and Dependabot) and security fixes continue
regardless of what the rest of the roadmap is doing.
