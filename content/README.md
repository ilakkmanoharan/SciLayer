# SciLayer published content

Committed scholarly manuscripts served on the public site. Each article lives in `content/articles/{slug}/`:

- `metadata.json` — title, authors, ORCID, article type, version, status
- `manuscript.md` (or `manuscript-v1.md`, `manuscript-v2.md`) — Markdown body

**Article catalog:** [`content/articles/catalog.json`](articles/catalog.json) and [`content/articles/README.md`](articles/README.md) — conceptual groupings (ASRA foundations, phases 1–9, specs, comparisons, NFM, platform essays). The `/articles` browse page renders these collections.

`content/kaggle-notebooks/` — archived ASRA Kaggle notebooks linked from related articles (Phase 1–9; upstream: [asra/kaggle-notebooks](https://github.com/ilakkmanoharan/asra/tree/main/kaggle-notebooks)).

`content/asra/` — phase research bundles (manuscripts, metadata, notebooks) plus the [ASRA memory monograph](asra/asra-theory-of-memory.md).

Source copies may also exist under `private/my-papers/`; the site reads from `content/articles/` only.

**Author:** Ilakkuvaselvi Manoharan (`0009-0008-8073-5416`)

## Mandatory GitHub → Vercel production → author profile workflow

For owner-approved public preprints, follow the production completion gate in [AGENTS.md](../AGENTS.md#mandatory-scilayer-production-and-author-profile-completion-gate--owner-directive-2027-01-01). A review PR or preview is not publication.

- [ ] Deduplicate by slug/research ID/version; verify canonical manuscript and PDF, author/ORCID, honest proof scope, AI disclosure and rights.
- [ ] Add metadata with `published_preprint`, actual release date and accurate byline; add editable manuscript and matching PDF at the production paths.
- [ ] Update `articles/catalog.json` and `articles/projects.json` so the paper appears in its correct collection and author-profile project. Do not create synthetic counts.
- [ ] Commit/merge the authorized release to the production-connected `main` branch after checks, then wait for the actual Vercel production deployment to become Ready.
- [ ] Verify the canonical live article, PDF, and exact listing at [Ilakkuvaselvi Manoharan's author profile](https://sci-layer.vercel.app/authors/0009-0008-8073-5416). Check the title, date, project, preprint label, author, and scope.
- [ ] Record checked deployment and live links in the publication register and hourly report. If not all checks pass, retain a concrete blocker; never report a PR/preview as published.
