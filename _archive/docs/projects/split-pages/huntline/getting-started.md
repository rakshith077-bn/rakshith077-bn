title: Getting started

<nav class="subnav"><a href="../">Overview</a><a href="../getting-started/" aria-current="page">Getting started</a><a href="../scoring/">How scoring works</a><a href="../story/">Story and roadmap</a></nav>

Huntline works in two places: Claude Code, and the Claude app with no terminal at all. Both need code execution with Python 3.9 or later. Reading job links needs web access; pasted postings work without it.

## Install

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

## First run

Setup reads your resume, asks a few questions, and writes two files:

| File | Holds |
|---|---|
| `profile.yml` | Target titles, level, location, work authorization, pay floor and weekly targets. Unknown values stay `null`; Huntline never guesses one. |
| `evidence.md` | Every role, project and result from your history, each with a fact ID that fit checks cite. |

## Everyday commands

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

## Your data

Everything lives in `huntline-data/` on your machine: `profile.yml`, `evidence.md`, `tracker.csv` and saved postings. Nothing is sent anywhere except to Claude while you use it. If you keep the folder inside a Git repository, ignore it:

```bash
echo "huntline-data/" >> .gitignore
```

## For contributors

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
