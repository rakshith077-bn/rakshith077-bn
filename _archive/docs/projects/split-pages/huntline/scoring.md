title: How scoring works

<nav class="subnav"><a href="../">Overview</a><a href="../getting-started/">Getting started</a><a href="../scoring/" aria-current="page">How scoring works</a><a href="../story/">Story and roadmap</a></nav>

The score is a structured judgment, not a measurement. Its job is consistency: every posting is judged by the same rubric, so scores can be compared with each other and, later, with your actual results.

## 1. Knockouts

Any of these, when the posting requires it, caps the score at 2 whatever the points:

- A required degree or field you don't have
- A certification or licence marked required (not "an asset") that you don't hold
- A work authorization or sponsorship conflict with your profile
- A required language you don't speak
- A citizenship or security-clearance requirement you can't meet
- A mandatory on-site location you won't work in or move to
- Required experience at least 2 years above yours (`knockout_years` in your profile)

If a knockout is uncertain, for example vague citizenship wording, Huntline doesn't apply it. It lists it as a question for you.

## 2. Seven weighted dimensions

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

## 3. Points to a score

<div class="bars">
<div class="bar"><span class="b-s">5</span><span class="b-t" style="--w:100%">85 and up · Apply today</span></div>
<div class="bar"><span class="b-s">4.5</span><span class="b-t" style="--w:92%">78–84 · Apply with light tailoring</span></div>
<div class="bar"><span class="b-s">4</span><span class="b-t" style="--w:82%">70–77 · Apply with tailoring</span></div>
<div class="bar"><span class="b-s">3.5</span><span class="b-t" style="--w:73%">62–69 · Apply if volume matters</span></div>
<div class="bar"><span class="b-s">3</span><span class="b-t" style="--w:65%">55–61 · Apply only with a referral</span></div>
<div class="bar"><span class="b-s">2</span><span class="b-t" style="--w:54%">40–54 · Skip unless referral</span></div>
<div class="bar"><span class="b-s">1</span><span class="b-t" style="--w:40%">Under 40 · Skip</span></div>
</div>

## Worked example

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

Adding one knockout to the same input, such as a required licence, would cap the score at 2 and the action at "Skip unless referral", even with 76 points.

## Why a script does the arithmetic

A language model is good at reading a posting and matching it to evidence. It is not reliable at applying the same weights the same way a hundred times. Splitting the work keeps the judgment where the model is strong and puts the arithmetic where it can't drift: `score.py` is deterministic and covered by unit tests.
