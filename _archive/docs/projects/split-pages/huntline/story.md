title: Story and roadmap

<nav class="subnav"><a href="../">Overview</a><a href="../getting-started/">Getting started</a><a href="../scoring/">How scoring works</a><a href="../story/" aria-current="page">Story and roadmap</a></nav>

## Where it started

Huntline began as my own job search tool. In November 2026 I was applying for new-grad roles and wanted a process I could trust, so I built it as a personal Claude skill in layers:

<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1054 102" style="min-width:843px;aspect-ratio:1054/102" role="img" aria-label="The original five-layer job search pipeline"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="170" height="70" rx="8" class="db "/><text x="95.0" y="47.0" text-anchor="middle" class="dt">Scan</text><text x="95.0" y="65.0" text-anchor="middle" class="ds">fresh roles, last 3–4 days</text><line x1="182" y1="51.0" x2="223" y2="51.0" class="da" marker-end="url(#da)"/><rect x="226" y="16" width="170" height="70" rx="8" class="db "/><text x="311.0" y="47.0" text-anchor="middle" class="dt">Fit check</text><text x="311.0" y="65.0" text-anchor="middle" class="ds">score 1 to 5</text><line x1="398" y1="51.0" x2="439" y2="51.0" class="da" marker-end="url(#da)"/><rect x="442" y="16" width="170" height="70" rx="8" class="db hl"/><text x="527.0" y="47.0" text-anchor="middle" class="dt">I pick</text><text x="527.0" y="65.0" text-anchor="middle" class="ds">human decides</text><line x1="614" y1="51.0" x2="655" y2="51.0" class="da" marker-end="url(#da)"/><rect x="658" y="16" width="170" height="70" rx="8" class="db "/><text x="743.0" y="47.0" text-anchor="middle" class="dt">Track</text><text x="743.0" y="65.0" text-anchor="middle" class="ds">one row per application</text><line x1="830" y1="51.0" x2="871" y2="51.0" class="da" marker-end="url(#da)"/><rect x="874" y="16" width="170" height="70" rx="8" class="db "/><text x="959.0" y="47.0" text-anchor="middle" class="dt">Resume</text><text x="959.0" y="65.0" text-anchor="middle" class="ds">suggested changes</text></svg></div><figcaption>The personal pipeline, November 2026. Every layer ran as a trial; Huntline 0.1 rebuilt Fit check and Track first.</figcaption></figure>

Each layer could be reviewed and tuned on its own. I ran it only as trials: I decided not to apply to any role it surfaced until it worked close to perfectly. Two lessons from those runs shaped everything after:

- **Scores had to be consistent.** A fit score that changes with the model's mood is useless for comparing jobs, which is why scoring moved into a fixed rubric and a script.
- **It must never invent experience.** Suggesting a resume line you can't back up in an interview is worse than no suggestion, which is why every match cites a fact from an evidence bank.

## Becoming a project

In December 2026 I decided to turn the pipeline into an open-source project that anyone job hunting could use, not just me, and to make it something people with no terminal experience could install. I named it Huntline.

Version 0.1.0 shipped on 12 December 2026, rewritten from scratch rather than adapted from the personal version:

| Area | In 0.1.0 |
|---|---|
| Setup | Builds `profile.yml` and an evidence bank with fact IDs from your resume, by conversation |
| Fit check | Knockouts, evidence matching, keyword coverage and a 1–5 score from a fixed rubric |
| Tracker | CSV tracker with duplicate checks, follow-up dates, a due list and a weekly count |
| Quality | 27 unit tests, a validator for Anthropic's skill-building rules, and a triggering test set |
| Release | GitHub Actions runs the tests on every push; tagged releases build `huntline-skill.zip` |

Since then, changes have focused on publishing: the skill description fits the Claude app's 200-character limit, and the plugin README lists everything Huntline runs, reads, writes, fetches and sends, as the Claude plugin directory requires.

## Where it's headed

| Version | Plan |
|---|---|
| 0.2 | **Scan:** find fresh roles from company ATS feeds and job boards, and check each one is live and real |
| 0.2 | Notion and Google Sheets as tracker options alongside CSV |
| 0.3 | Networking and follow-up drafts, and a weekly review that tunes scoring against your actual results |
| 1.0 | Public release |
| Add-on | **Huntline Tailor:** resume tailoring with an evidence check on every line |

## Principles that won't change

- **Free and open source at the core.** Everything except resume tailoring stays free under the MIT licence. Tailoring is the one paid add-on.
- **Evidence over persuasion.** Huntline helps you present what's true, never what sounds good.
- **Your data, your machine.** No accounts, no server, no tracking.
- **You press send.** Huntline never applies or messages anyone on your behalf.
