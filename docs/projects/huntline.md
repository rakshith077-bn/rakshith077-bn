title: Huntline

A job search agent for people who have never opened a terminal. Huntline runs inside Claude, scores any job posting from 1 to 5 against your real experience, and keeps your application tracker up to date.

<p class="facts"><span>Version 0.1.0</span><span>MIT licence</span><span>Python standard library only</span><span>27 tests</span><a href="https://github.com/rakshith077-bn/Huntline">Source on GitHub</a></p>

## What it does

- **Learns you once.** You give it your resume and answer a few questions. It builds an *evidence bank*: every role, project and number from your history, each with an ID.
- **Scores any job from 1 to 5.** Paste a posting. Huntline checks for knockouts, matches each requirement to your evidence, and scores it with a fixed rubric, so every job is judged the same way.
- **Never makes things up.** Every match cites a fact from your evidence bank. Gaps are shown as gaps, with the fastest honest way to close them.
- **Tracks your applications.** Add, update and list applications, see which follow-ups are due, and count this week against your target.
- **Leaves you in control.** It never applies, fills in forms or sends messages for you.

## How it fits together

<!-- vale off -->
<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1200 330" style="min-width:960px;aspect-ratio:1200/330" role="img" aria-label="Huntline architecture: Claude loads SKILL.md, which routes to setup, fit and track modes backed by Python scripts that read and write local files"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="135" width="130" height="70" rx="8" class="db "/><text x="75.0" y="166.0" text-anchor="middle" class="dt">You</text><text x="75.0" y="184.0" text-anchor="middle" class="ds">resume, postings</text><line x1="142" y1="170" x2="186" y2="170" class="da" marker-end="url(#da)"/><text x="164.0" y="160" text-anchor="middle" class="dl">chat</text><rect x="188" y="135" width="150" height="70" rx="8" class="db "/><text x="263.0" y="166.0" text-anchor="middle" class="dt">Claude</text><text x="263.0" y="184.0" text-anchor="middle" class="ds">Code or the app</text><line x1="340" y1="170" x2="384" y2="170" class="da" marker-end="url(#da)"/><text x="362.0" y="160" text-anchor="middle" class="dl">loads</text><rect x="386" y="135" width="150" height="70" rx="8" class="db hl"/><text x="461.0" y="166.0" text-anchor="middle" class="dt">SKILL.md</text><text x="461.0" y="184.0" text-anchor="middle" class="ds">router + rules</text><rect x="590" y="30" width="160" height="70" rx="8" class="db "/><text x="670.0" y="61.0" text-anchor="middle" class="dt">setup</text><text x="670.0" y="79.0" text-anchor="middle" class="ds">modes/setup.md</text><line x1="538" y1="170" x2="588" y2="65" class="da" marker-end="url(#da)"/><rect x="590" y="135" width="160" height="70" rx="8" class="db "/><text x="670.0" y="166.0" text-anchor="middle" class="dt">fit</text><text x="670.0" y="184.0" text-anchor="middle" class="ds">modes/fit.md + rubric</text><line x1="538" y1="170" x2="588" y2="170" class="da" marker-end="url(#da)"/><rect x="590" y="240" width="160" height="70" rx="8" class="db "/><text x="670.0" y="271.0" text-anchor="middle" class="dt">track</text><text x="670.0" y="289.0" text-anchor="middle" class="ds">modes/track.md</text><line x1="538" y1="170" x2="588" y2="275" class="da" marker-end="url(#da)"/><rect x="800" y="95" width="140" height="50" rx="8" class="db "/><text x="870.0" y="116.0" text-anchor="middle" class="dt">keywords.py</text><text x="870.0" y="134.0" text-anchor="middle" class="ds">coverage</text><rect x="800" y="165" width="140" height="50" rx="8" class="db "/><text x="870.0" y="186.0" text-anchor="middle" class="dt">score.py</text><text x="870.0" y="204.0" text-anchor="middle" class="ds">points → 1–5</text><rect x="800" y="245" width="140" height="60" rx="8" class="db "/><text x="870.0" y="271.0" text-anchor="middle" class="dt">tracker.py</text><text x="870.0" y="289.0" text-anchor="middle" class="ds">add, update, due</text><line x1="752" y1="170" x2="798" y2="120" class="da" marker-end="url(#da)"/><line x1="752" y1="170" x2="798" y2="190" class="da" marker-end="url(#da)"/><line x1="752" y1="275" x2="798" y2="275" class="da" marker-end="url(#da)"/><rect x="990" y="20" width="200" height="300" rx="8" class="db dbx"/><text x="1090" y="50" text-anchor="middle" class="dt">huntline-data/</text><text x="1090" y="90" text-anchor="middle" class="dm">profile.yml</text><text x="1090" y="120" text-anchor="middle" class="dm">evidence.md</text><text x="1090" y="150" text-anchor="middle" class="dm">tracker.csv</text><text x="1090" y="180" text-anchor="middle" class="dm">postings/</text><line x1="752" y1="65" x2="988" y2="65" class="da" marker-end="url(#da)"/><text x="870" y="55" text-anchor="middle" class="dl">writes profile + evidence</text><line x1="942" y1="275" x2="988" y2="275" class="da" marker-end="url(#da)"/><text x="1090" y="250" text-anchor="middle" class="ds">on your machine</text></svg></div><figcaption>Judgment stays with Claude; anything that must be exact, the score and every tracker row, goes through a tested Python script.</figcaption></figure>
<!-- vale on -->

Claude reads `SKILL.md`, which routes each request to one of three modes. Anything that must be exact, such as the score or a tracker row, goes through a Python script, never through the model's judgment. Your data stays in a `huntline-data/` folder on your own machine.

## Getting started

Huntline works in two places: Claude Code, and the Claude app with no terminal at all. Both need code execution with Python 3.9 or later. Reading job links needs web access; pasted postings work without it.

### Install

/// tab | Claude Code

```bash
/plugin install huntline --marketplace rakshith077-bn/huntline
```

Then say **"Set up Huntline."**
///

/// tab | Claude app

1. Download `huntline-skill.zip` from the [latest release](https://github.com/rakshith077-bn/Huntline/releases).
2. Add it as a custom skill in Claude's settings by uploading the zip.
3. Start a chat and say **"Set up Huntline."**

In the Claude app your profile and tracker are files in the chat. Huntline offers them for download after each change; upload them at the start of your next chat.
///

### First run

Setup reads your resume, asks a few questions, and writes two files:

| File | Holds |
|---|---|
| `profile.yml` | Target titles, level, location, work authorization, pay floor and weekly targets. Unknown values stay `null`; Huntline never guesses one. |
| `evidence.md` | Every role, project and result from your history, each with a fact ID that fit checks cite. |

### Everyday commands

You talk to it in plain language. These all work:

| Say | What happens |
|---|---|
| "Set up Huntline" | Builds your profile and evidence bank from your resume |
| Paste a posting, or "Fit" plus a link | Scores it from 1 to 5, with evidence |
| "Track it" | Adds the last job you checked to the tracker |
| "Applied 3" | Marks application 3 as applied and sets a follow-up in 7 days |
| "Update 3 Interview Jan 20" | Changes its status |
| "Follow-ups" | Lists applications due for a follow-up |
| "This week" | Applications this week against your target |

### Your data

Everything lives in `huntline-data/` on your machine: `profile.yml`, `evidence.md`, `tracker.csv` and saved postings. Nothing is sent anywhere except to Claude while you use it. If you keep the folder inside a Git repository, ignore it:

```bash
echo "huntline-data/" >> .gitignore
```

### For contributors

```bash
git clone https://github.com/rakshith077-bn/Huntline.git
cd Huntline
python3 tests/validate_skill.py      # checks the skill against Anthropic's skill-building rules
python3 -m unittest discover tests   # 27 script tests
```

The scripts use only the Python standard library. `tests/triggers.md` is the manual check that Huntline starts when it should and stays quiet when it shouldn't; run it before each release.

```text
.claude-plugin/marketplace.json      # lets Claude Code install from this repo
plugins/huntline/
  .claude-plugin/plugin.json
  skills/huntline/                   # the skill (this folder is what the zip contains)
    SKILL.md                         # router and core rules
    scripts/                         # score.py, keywords.py, tracker.py
    references/                      # rubric.md, modes/setup.md, modes/fit.md, modes/track.md
    assets/                          # profile.yml and evidence.md templates
tests/                               # validator, unit tests, triggering tests
```

## How scoring works

The score is a structured judgment, not a measurement. Its job is consistency: every posting is judged by the same rubric, so scores can be compared with each other and, later, with your actual results.

### 1. Knockouts

Any of these, when the posting requires it, caps the score at 2 whatever the points:

- A required degree or field you don't have
- A certification or licence marked required (not "an asset") that you don't hold
- A work authorization or sponsorship conflict with your profile
- A required language you don't speak
- A citizenship or security-clearance requirement you can't meet
- A mandatory on-site location you won't work in or move to
- Required experience at least 2 years above yours (`knockout_years` in your profile)

If a knockout is uncertain, for example vague citizenship wording, Huntline doesn't apply it. It lists it as a question for you.

### 2. Seven weighted dimensions

Claude sets each dimension as a ratio from 0 to 1, citing evidence. A script applies the weights.

| Dimension | Weight | How the ratio is set |
|---|---:|---|
| Must-haves | 35 | (evidenced must-haves + 0.5 × listed-only) ÷ all must-haves |
| Duties | 20 | How many of the top 5 duties an evidence fact backs, ÷ 5 |
| Level | 20 | Years asked against yours: at or below = 1.0, 1 over = 0.75, 2 over = 0.4, more = 0.1 |
| Domain | 10 | Same industry = 1.0, closely transferable = 0.6, unrelated = 0.2 |
| Nice-to-haves | 5 | Covered ÷ listed (1.0 if none are listed) |
| Logistics | 5 | Location, pay and contract type against your profile |
| Odds | 5 | Fresh posting, few applicants or a contact raise it; a stale repost lowers it |

You can change the weights in `profile.yml` under `scoring.weights`.

### 3. Points to a score

<div class="bars">
<div class="bar"><span class="b-s">5</span><span class="b-t" style="--w:100%">85 and up · Apply today</span></div>
<div class="bar"><span class="b-s">4.5</span><span class="b-t" style="--w:92%">78–84 · Apply with light tailoring</span></div>
<div class="bar"><span class="b-s">4</span><span class="b-t" style="--w:82%">70–77 · Apply with tailoring</span></div>
<div class="bar"><span class="b-s">3.5</span><span class="b-t" style="--w:73%">62–69 · Apply if volume matters</span></div>
<div class="bar"><span class="b-s">3</span><span class="b-t" style="--w:65%">55–61 · Apply only with a referral</span></div>
<div class="bar"><span class="b-s">2</span><span class="b-t" style="--w:54%">40–54 · Skip unless referral</span></div>
<div class="bar"><span class="b-s">1</span><span class="b-t" style="--w:40%">Under 40 · Skip</span></div>
</div>

### Worked example

A posting where most must-haves are evidenced, the level matches and the domain is transferable:

```bash
echo '{"dimensions": {"must_haves": 0.8, "duties": 0.6, "level": 1.0, "domain": 0.6,
       "nice_to_haves": 0.5, "logistics": 1.0, "odds": 0.5}, "knockouts": []}' \
  | python3 scripts/score.py
```

```json
{
  "points": 76,
  "score": 4.0,
  "action": "Apply with tailoring",
  "knockouts": [],
  "breakdown": {
    "must_haves": 28.0, "duties": 12.0, "level": 20.0, "domain": 6.0,
    "nice_to_haves": 2.5, "logistics": 5.0, "odds": 2.5
  }
}
```

Adding one knockout to the same input, such as a required licence, would cap the score at 2 and the action at "Skip unless referral," even with 76 points.

### Why a script does the arithmetic

A language model is good at reading a posting and matching it to evidence. It is not reliable at applying the same weights the same way a hundred times. Splitting the work keeps the judgment where the model is strong and puts the arithmetic where it can't drift: `score.py` is deterministic and covered by unit tests.

## Story and roadmap

### Where it started

Huntline began as my own job search tool. In November 2026 I was applying for new-grad roles and wanted a process I could trust, so I built it as a personal Claude skill in layers:

<!-- vale off -->
<figure class="dia"><div class="dia-scroll"><svg viewBox="0 0 1054 102" style="min-width:843px;aspect-ratio:1054/102" role="img" aria-label="The original five-layer job search pipeline"><defs><marker id="da" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker></defs><rect x="10" y="16" width="170" height="70" rx="8" class="db "/><text x="95.0" y="47.0" text-anchor="middle" class="dt">Scan</text><text x="95.0" y="65.0" text-anchor="middle" class="ds">fresh roles, last 3–4 days</text><line x1="182" y1="51.0" x2="223" y2="51.0" class="da" marker-end="url(#da)"/><rect x="226" y="16" width="170" height="70" rx="8" class="db "/><text x="311.0" y="47.0" text-anchor="middle" class="dt">Fit check</text><text x="311.0" y="65.0" text-anchor="middle" class="ds">score 1 to 5</text><line x1="398" y1="51.0" x2="439" y2="51.0" class="da" marker-end="url(#da)"/><rect x="442" y="16" width="170" height="70" rx="8" class="db hl"/><text x="527.0" y="47.0" text-anchor="middle" class="dt">I pick</text><text x="527.0" y="65.0" text-anchor="middle" class="ds">human decides</text><line x1="614" y1="51.0" x2="655" y2="51.0" class="da" marker-end="url(#da)"/><rect x="658" y="16" width="170" height="70" rx="8" class="db "/><text x="743.0" y="47.0" text-anchor="middle" class="dt">Track</text><text x="743.0" y="65.0" text-anchor="middle" class="ds">one row per application</text><line x1="830" y1="51.0" x2="871" y2="51.0" class="da" marker-end="url(#da)"/><rect x="874" y="16" width="170" height="70" rx="8" class="db "/><text x="959.0" y="47.0" text-anchor="middle" class="dt">Resume</text><text x="959.0" y="65.0" text-anchor="middle" class="ds">suggested changes</text></svg></div><figcaption>The personal pipeline, November 2026. Every layer ran as a trial; Huntline 0.1 rebuilt Fit check and Track first.</figcaption></figure>
<!-- vale on -->

Each layer could be reviewed and tuned on its own. I ran it only as trials: I decided not to apply to any role it surfaced until it worked close to perfectly. Two lessons from those runs shaped everything after:

- **Scores had to be consistent.** A fit score that changes with the model's mood is useless for comparing jobs, which is why scoring moved into a fixed rubric and a script.
- **It must never invent experience.** Suggesting a resume line you can't back up in an interview is worse than no suggestion, which is why every match cites a fact from an evidence bank.

### Becoming a project

In December 2026 I decided to turn the pipeline into an open-source project that anyone job hunting could use, not just me, and to make it something people with no terminal experience could install. I named it Huntline.

Version 0.1.0 shipped on December 12, 2026, rewritten from scratch rather than adapted from the personal version:

| Area | In 0.1.0 |
|---|---|
| Setup | Builds `profile.yml` and an evidence bank with fact IDs from your resume, by conversation |
| Fit check | Knockouts, evidence matching, keyword coverage and a 1–5 score from a fixed rubric |
| Tracker | CSV tracker with duplicate checks, follow-up dates, a due list and a weekly count |
| Quality | 27 unit tests, a validator for Anthropic's skill-building rules, and a triggering test set |
| Release | GitHub Actions runs the tests on every push; tagged releases build `huntline-skill.zip` |

Since then, changes have focused on publishing: the skill description fits the Claude app's 200-character limit, and the plugin README lists everything Huntline runs, reads, writes, fetches and sends, as the Claude plugin directory requires.

### Where it's headed

| Version | Plan |
|---|---|
| 0.2 | **Scan:** find fresh roles from company ATS feeds and job boards, and check each one is live and real |
| 0.2 | Notion and Google Sheets as tracker options alongside CSV |
| 0.3 | Networking and follow-up drafts, and a weekly review that tunes scoring against your actual results |
| 1.0 | Public release |
| Add-on | **Huntline Tailor:** resume tailoring with an evidence check on every line |

### Principles that won't change

- **Free and open source at the core.** Everything except resume tailoring stays free under the MIT licence. Tailoring is the one paid add-on.
- **Evidence over persuasion.** Huntline helps you present what's true, never what sounds good.
- **Your data, your machine.** No accounts, no server, no tracking.
- **You press send.** Huntline never applies or messages anyone on your behalf.
