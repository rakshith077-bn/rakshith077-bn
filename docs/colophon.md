title: How this site is built

This site is written the way engineering teams write documentation: as Markdown in a Git repository, checked by machines on every change, and published automatically.

<!-- vale off -->
<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1054 102" style="min-width:843px;aspect-ratio:1054/102" role="img" aria-label="Publishing pipeline for this site"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="170" height="70" rx="8" class="db "/><text x="95.0" y="47.0" text-anchor="middle" class="dt">Markdown</text><text x="95.0" y="65.0" text-anchor="middle" class="ds">docs/ in Git</text><line x1="182" y1="51.0" x2="223" y2="51.0" class="da" marker-end="url(#da)"/><rect x="226" y="16" width="170" height="70" rx="8" class="db "/><text x="311.0" y="47.0" text-anchor="middle" class="dt">Pull request</text><text x="311.0" y="65.0" text-anchor="middle" class="ds">every change</text><line x1="398" y1="51.0" x2="439" y2="51.0" class="da" marker-end="url(#da)"/><rect x="442" y="16" width="170" height="70" rx="8" class="db hl"/><text x="527.0" y="47.0" text-anchor="middle" class="dt">CI checks</text><text x="527.0" y="65.0" text-anchor="middle" class="ds">strict build · Vale · lychee</text><line x1="614" y1="51.0" x2="655" y2="51.0" class="da" marker-end="url(#da)"/><rect x="658" y="16" width="170" height="70" rx="8" class="db "/><text x="743.0" y="47.0" text-anchor="middle" class="dt">Merge to main</text><text x="743.0" y="65.0" text-anchor="middle" class="ds">after checks pass</text><line x1="830" y1="51.0" x2="871" y2="51.0" class="da" marker-end="url(#da)"/><rect x="874" y="16" width="170" height="70" rx="8" class="db "/><text x="959.0" y="47.0" text-anchor="middle" class="dt">GitHub Pages</text><text x="959.0" y="65.0" text-anchor="middle" class="ds">rakshithbn.dev</text></svg></div><figcaption>Nothing reaches the live site without passing the same three checks.</figcaption></figure>
<!-- vale on -->

## Structure

Every project is one page with the same sections, so a reader always knows where to look. The list on the right jumps between them.

| Section | Answers |
|---|---|
| Overview | What is it, what problem does it solve, and how well does it work? |
| Getting started / Quickstart | How do I run it? Exact commands, copyable. |
| How it works | What happens inside, and why was it designed that way? |
| Results | What were the numbers, and what are the limits on reading them? |

Project pages are reference material. Opinions and narrative go under Blog.

## Checks on every change

A GitHub Actions workflow runs on every pull request and every push to `main`:

| Check | Tool | Fails the build when |
|---|---|---|
| Build | `mkdocs build --strict` | A link points to a page that doesn't exist, or a page is missing from the navigation |
| Prose | [Vale](https://vale.sh) with the Google style | A sentence breaks an error-level style rule |
| Links | [lychee](https://lychee.cli.rs) | Any link on the built site is broken |

When all three pass on `main`, the same workflow publishes the site to GitHub Pages.

## Run it locally

```bash
python3.12 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
mkdocs serve            # preview at http://127.0.0.1:8000
./scripts/check.sh       # strict build, Vale and lychee, as CI runs them
```

Built with [MkDocs](https://www.mkdocs.org) and the [shadcn theme](https://github.com/asiffer/mkdocs-shadcn).
