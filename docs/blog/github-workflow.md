title: How GitHub Works

# How one change moves through a GitHub org repo

A single feature followed from an empty repo in an organization to production: 17 steps across your laptop, GitHub, the pull request, GitHub Actions and reviewers. Click any number in the chart to jump to its commands.

<p class="ghwf-note">The org (acme-corp), people, commit IDs and command output are sample values.</p>

<figure class="ghwf"><div class="ghwf-scroll"><svg viewBox="0 0 2080 920" role="img" aria-label="Swimlane chart of one change moving from the working tree to a squash merge into protected main, deploy and release."><defs><marker id="a" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" fill="currentColor"/></marker><marker id="ab" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0 0L10 5L0 10z" style="fill:var(--gh-f)"/></marker></defs>
<rect x="0" y="60" width="2080" height="240" class="pl"/><rect x="0" y="60" width="180" height="240" class="pc"/>
<text x="16" y="86" text-anchor="start" class="lt"><tspan x="16" dy="0">Your laptop</tspan></text>
<text x="16" y="115" text-anchor="start" class="ls"><tspan x="16" dy="0">Working tree</tspan></text>
<line x1="190" y1="110" x2="2060" y2="110" class="sub"/>
<text x="16" y="185" text-anchor="start" class="ls"><tspan x="16" dy="0">Staging area</tspan></text>
<line x1="190" y1="180" x2="2060" y2="180" class="sub"/>
<text x="16" y="255" text-anchor="start" class="ls"><tspan x="16" dy="0">Local repo (.git)</tspan></text>
<line x1="190" y1="250" x2="2060" y2="250" class="sub"/>
<rect x="0" y="310" width="2080" height="210" class="pl"/><rect x="0" y="310" width="180" height="210" class="pc"/>
<text x="16" y="336" text-anchor="start" class="lt"><tspan x="16" dy="0">GitHub (origin)</tspan></text>
<text x="16" y="375" text-anchor="start" class="ls"><tspan x="16" dy="0">main · protected</tspan></text>
<line x1="190" y1="370" x2="2060" y2="370" class="sub"/>
<text x="16" y="465" text-anchor="start" class="ls"><tspan x="16" dy="0">feature/42-…</tspan></text>
<line x1="190" y1="460" x2="2060" y2="460" class="sub"/>
<rect x="0" y="530" width="2080" height="110" class="pl"/><rect x="0" y="530" width="180" height="110" class="pc"/>
<text x="16" y="556" text-anchor="start" class="lt"><tspan x="16" dy="0">Issues &amp; PRs</tspan></text>
<rect x="0" y="650" width="2080" height="130" class="pl"/><rect x="0" y="650" width="180" height="130" class="pc"/>
<text x="16" y="676" text-anchor="start" class="lt"><tspan x="16" dy="0">GitHub Actions</tspan></text>
<rect x="0" y="790" width="2080" height="120" class="pl"/><rect x="0" y="790" width="180" height="120" class="pc"/>
<text x="16" y="816" text-anchor="start" class="lt"><tspan x="16" dy="0">Reviewers</tspan></text>
<line x1="240" y1="46" x2="240" y2="910" class="gd"/>
<a href="#s1"><circle cx="240" cy="28" r="14" class="num"/><text x="240" y="33" text-anchor="middle" class="nt">1</text></a>
<line x1="350" y1="46" x2="350" y2="910" class="gd"/>
<a href="#s2"><circle cx="350" cy="28" r="14" class="num"/><text x="350" y="33" text-anchor="middle" class="nt">2</text></a>
<line x1="460" y1="46" x2="460" y2="910" class="gd"/>
<a href="#s3"><circle cx="460" cy="28" r="14" class="num"/><text x="460" y="33" text-anchor="middle" class="nt">3</text></a>
<line x1="570" y1="46" x2="570" y2="910" class="gd"/>
<a href="#s4"><circle cx="570" cy="28" r="14" class="num"/><text x="570" y="33" text-anchor="middle" class="nt">4</text></a>
<line x1="680" y1="46" x2="680" y2="910" class="gd"/>
<a href="#s5"><circle cx="680" cy="28" r="14" class="num"/><text x="680" y="33" text-anchor="middle" class="nt">5</text></a>
<line x1="790" y1="46" x2="790" y2="910" class="gd"/>
<a href="#s6"><circle cx="790" cy="28" r="14" class="num"/><text x="790" y="33" text-anchor="middle" class="nt">6</text></a>
<line x1="900" y1="46" x2="900" y2="910" class="gd"/>
<a href="#s7"><circle cx="900" cy="28" r="14" class="num"/><text x="900" y="33" text-anchor="middle" class="nt">7</text></a>
<line x1="1010" y1="46" x2="1010" y2="910" class="gd"/>
<a href="#s8"><circle cx="1010" cy="28" r="14" class="num"/><text x="1010" y="33" text-anchor="middle" class="nt">8</text></a>
<line x1="1120" y1="46" x2="1120" y2="910" class="gd"/>
<a href="#s9"><circle cx="1120" cy="28" r="14" class="num"/><text x="1120" y="33" text-anchor="middle" class="nt">9</text></a>
<line x1="1230" y1="46" x2="1230" y2="910" class="gd"/>
<a href="#s10"><circle cx="1230" cy="28" r="14" class="num"/><text x="1230" y="33" text-anchor="middle" class="nt">10</text></a>
<line x1="1340" y1="46" x2="1340" y2="910" class="gd"/>
<a href="#s11"><circle cx="1340" cy="28" r="14" class="num"/><text x="1340" y="33" text-anchor="middle" class="nt">11</text></a>
<line x1="1450" y1="46" x2="1450" y2="910" class="gd"/>
<a href="#s12"><circle cx="1450" cy="28" r="14" class="num"/><text x="1450" y="33" text-anchor="middle" class="nt">12</text></a>
<line x1="1560" y1="46" x2="1560" y2="910" class="gd"/>
<a href="#s13"><circle cx="1560" cy="28" r="14" class="num"/><text x="1560" y="33" text-anchor="middle" class="nt">13</text></a>
<line x1="1670" y1="46" x2="1670" y2="910" class="gd"/>
<a href="#s14"><circle cx="1670" cy="28" r="14" class="num"/><text x="1670" y="33" text-anchor="middle" class="nt">14</text></a>
<line x1="1780" y1="46" x2="1780" y2="910" class="gd"/>
<a href="#s15"><circle cx="1780" cy="28" r="14" class="num"/><text x="1780" y="33" text-anchor="middle" class="nt">15</text></a>
<line x1="1890" y1="46" x2="1890" y2="910" class="gd"/>
<a href="#s16"><circle cx="1890" cy="28" r="14" class="num"/><text x="1890" y="33" text-anchor="middle" class="nt">16</text></a>
<line x1="2000" y1="46" x2="2000" y2="910" class="gd"/>
<a href="#s17"><circle cx="2000" cy="28" r="14" class="num"/><text x="2000" y="33" text-anchor="middle" class="nt">17</text></a>
<line x1="240" y1="370" x2="2050" y2="370" class="main"/>
<line x1="460" y1="250" x2="1450" y2="250" class="fl"/>
<line x1="900" y1="460" x2="1670" y2="460" class="fr"/>
<line x1="1060" y1="585" x2="1620" y2="585" class="prl"/>
<circle cx="240" cy="370" r="7" class="dot dk"/>
<text x="240" y="352" text-anchor="middle" class=""><tspan x="240" dy="0">init commit</tspan></text>
<text x="240" y="402" text-anchor="middle" class="m"><tspan x="240" dy="0">ruleset on main:</tspan><tspan x="240" dy="16">PR + 1 approval</tspan><tspan x="240" dy="16">+ CI green</tspan></text>
<text x="240" y="709" text-anchor="middle" class="m"><tspan x="240" dy="0">ci.yml +</tspan><tspan x="240" dy="16">deploy.yml</tspan></text>
<text x="240" y="844" text-anchor="middle" class="m"><tspan x="240" dy="0">team: write</tspan><tspan x="240" dy="16">CODEOWNERS</tspan></text>
<line x1="350" y1="360" x2="350" y2="261" class="ar " marker-end="url(#a)"/>
<circle cx="350" cy="250" r="7" class="dot do"/>
<text x="350" y="236" text-anchor="middle" class=""><tspan x="350" dy="0">main</tspan></text>
<text x="358" y="334" text-anchor="start" class="cm"><tspan x="358" dy="0">git clone</tspan></text>
<circle cx="460" cy="250" r="7" class="dot db"/>
<text x="460" y="274" text-anchor="middle" class="cm"><tspan x="460" dy="0">switch -c</tspan><tspan x="460" dy="16">feature/42</tspan></text>
<rect x="410" y="563" width="100" height="44" rx="6" class="bx "/>
<text x="460.0" y="582.0" text-anchor="middle" class="bt"><tspan x="460.0" dy="0">Issue #42</tspan><tspan x="460.0" dy="16">refund API</tspan></text>
<circle cx="570" cy="110" r="7" class="dot db"/>
<text x="570" y="94" text-anchor="middle" class=""><tspan x="570" dy="0">edit files</tspan></text>
<text x="558" y="132" text-anchor="end" class="m"><tspan x="558" dy="0">M refunds.py</tspan></text>
<line x1="578" y1="116" x2="671" y2="174" class="ar b" marker-end="url(#ab)"/>
<circle cx="680" cy="180" r="7" class="dot db"/>
<text x="666" y="200" text-anchor="end" class="cm"><tspan x="666" dy="0">git add</tspan></text>
<line x1="688" y1="186" x2="781" y2="244" class="ar b" marker-end="url(#ab)"/>
<circle cx="790" cy="250" r="7" class="dot db"/>
<text x="776" y="272" text-anchor="end" class="cm"><tspan x="776" dy="0">git commit</tspan><tspan x="776" dy="16">a1f3c9e</tspan></text>
<line x1="795" y1="257" x2="896" y2="451" class="ar b" marker-end="url(#ab)"/>
<circle cx="900" cy="460" r="7" class="dot db"/>
<text x="900" y="486" text-anchor="middle" class="m"><tspan x="900" dy="0">a1f3c9e</tspan></text>
<text x="908" y="330" text-anchor="start" class="cm"><tspan x="908" dy="0">git push -u</tspan></text>
<line x1="1010" y1="463" x2="1010" y2="561" class="ar " marker-end="url(#a)"/>
<rect x="960" y="563" width="100" height="44" rx="6" class="bx "/>
<text x="1010.0" y="582.0" text-anchor="middle" class="bt"><tspan x="1010.0" dy="0">PR #57 open</tspan><tspan x="1010.0" dy="16">feature → main</tspan></text>
<text x="1018" y="506" text-anchor="start" class="cm"><tspan x="1018" dy="0">gh pr create</tspan></text>
<line x1="1010" y1="608" x2="1010" y2="824" class="ar ds" marker-end="url(#a)"/>
<text x="1010" y="846" text-anchor="middle" class="m"><tspan x="1010" dy="0">auto-requests</tspan><tspan x="1010" dy="16">@maya-r</tspan></text>
<line x1="1120" y1="591" x2="1120" y2="688" class="ar " marker-end="url(#a)"/>
<rect x="1070" y="690" width="100" height="50" rx="6" class="bx bad"/>
<text x="1120.0" y="712.0" text-anchor="middle" class="bt"><tspan x="1120.0" dy="0">CI run #1</tspan><tspan x="1120.0" dy="16">lint ✓ test ✗</tspan></text>
<path d="M1114 579l12 12m0-12l-12 12" class="xb"/>
<text x="1120" y="571" text-anchor="middle" class="bad"><tspan x="1120" dy="0">checks ✗</tspan></text>
<text x="1128" y="619" text-anchor="start" class="cm"><tspan x="1128" dy="0">pull_request</tspan></text>
<line x1="1230" y1="826" x2="1230" y2="593" class="ar " marker-end="url(#a)"/>
<rect x="1180" y="828" width="100" height="44" rx="6" class="bx bad"/>
<text x="1230.0" y="847.0" text-anchor="middle" class="bt"><tspan x="1230.0" dy="0">@maya-r</tspan><tspan x="1230.0" dy="16">changes req.</tspan></text>
<circle cx="1230" cy="585" r="6" class="dot dr"/>
<text x="1230" y="571" text-anchor="middle" class="bad"><tspan x="1230" dy="0">review</tspan></text>
<circle cx="1285" cy="370" r="7" class="dot dk"/>
<text x="1275" y="356" text-anchor="end" class="m"><tspan x="1275" dy="0">c9d01a3 · #55</tspan></text>
<circle cx="1340" cy="110" r="7" class="dot db"/>
<text x="1340" y="94" text-anchor="middle" class=""><tspan x="1340" dy="0">fix bug</tspan></text>
<line x1="1340" y1="118" x2="1340" y2="240" class="ar b" marker-end="url(#ab)"/>
<text x="1348" y="180" text-anchor="start" class="cm"><tspan x="1348" dy="0">add +</tspan><tspan x="1348" dy="16">commit</tspan></text>
<circle cx="1340" cy="250" r="7" class="dot db"/>
<line x1="1340" y1="258" x2="1340" y2="450" class="ar b" marker-end="url(#ab)"/>
<text x="1348" y="425" text-anchor="start" class="cm"><tspan x="1348" dy="0">push</tspan></text>
<circle cx="1340" cy="460" r="7" class="dot db"/>
<text x="1348" y="484" text-anchor="start" class="m"><tspan x="1348" dy="0">b7e2d40</tspan></text>
<line x1="1340" y1="468" x2="1340" y2="688" class="ar " marker-end="url(#a)"/>
<circle cx="1340" cy="585" r="6" class="dot dG"/>
<rect x="1290" y="690" width="100" height="50" rx="6" class="bx ok"/>
<text x="1340.0" y="712.0" text-anchor="middle" class="bt"><tspan x="1340.0" dy="0">CI run #2</tspan><tspan x="1340.0" dy="16">all ✓</tspan></text>
<line x1="1292" y1="364" x2="1441" y2="256" class="ar " marker-end="url(#a)"/>
<text x="1322" y="328" text-anchor="end" class="cm"><tspan x="1322" dy="0">git fetch</tspan></text>
<circle cx="1450" cy="250" r="7" class="dot db"/>
<text x="1462" y="272" text-anchor="start" class="cm"><tspan x="1462" dy="0">rebase onto</tspan><tspan x="1462" dy="16">origin/main</tspan></text>
<line x1="1450" y1="258" x2="1450" y2="450" class="ar b" marker-end="url(#ab)"/>
<text x="1458" y="420" text-anchor="start" class="cm"><tspan x="1458" dy="0">--force-</tspan><tspan x="1458" dy="16">with-lease</tspan></text>
<circle cx="1450" cy="460" r="7" class="dot db"/>
<text x="1458" y="484" text-anchor="start" class="m"><tspan x="1458" dy="0">3e81f0c</tspan></text>
<line x1="1450" y1="468" x2="1450" y2="688" class="ar " marker-end="url(#a)"/>
<circle cx="1450" cy="585" r="6" class="dot dG"/>
<rect x="1400" y="690" width="100" height="50" rx="6" class="bx ok"/>
<text x="1450.0" y="712.0" text-anchor="middle" class="bt"><tspan x="1450.0" dy="0">CI run #3</tspan><tspan x="1450.0" dy="16">all ✓</tspan></text>
<line x1="1560" y1="826" x2="1560" y2="593" class="ar " marker-end="url(#a)"/>
<rect x="1510" y="828" width="100" height="44" rx="6" class="bx ok"/>
<text x="1560.0" y="847.0" text-anchor="middle" class="bt"><tspan x="1560.0" dy="0">@maya-r</tspan><tspan x="1560.0" dy="16">approved ✓</tspan></text>
<circle cx="1560" cy="585" r="6" class="dot dG"/>
<text x="1560" y="571" text-anchor="middle" class="ok"><tspan x="1560" dy="0">mergeable</tspan></text>
<line x1="1670" y1="452" x2="1670" y2="383" class="ar " marker-end="url(#a)"/>
<circle cx="1670" cy="370" r="11" class="dot dy"/>
<text x="1670" y="348" text-anchor="middle" class=""><tspan x="1670" dy="0">e4a77f2 squash</tspan></text>
<text x="1670" y="486" text-anchor="middle" class="m"><tspan x="1670" dy="0">branch</tspan><tspan x="1670" dy="16">deleted</tspan></text>
<text x="1678" y="420" text-anchor="start" class="cm"><tspan x="1678" dy="0">merge</tspan></text>
<rect x="1618" y="563" width="104" height="44" rx="6" class="bx "/>
<text x="1670.0" y="582.0" text-anchor="middle" class="bt"><tspan x="1670.0" dy="0">PR #57 merged</tspan><tspan x="1670.0" dy="16">#42 closed</tspan></text>
<line x1="1780" y1="374" x2="1780" y2="681" class="ar " marker-end="url(#a)"/>
<text x="1788" y="420" text-anchor="start" class="cm"><tspan x="1788" dy="0">on: push</tspan></text>
<rect x="1728" y="683" width="104" height="64" rx="6" class="bx ok"/>
<text x="1780.0" y="704.0" text-anchor="middle" class="bt"><tspan x="1780.0" dy="0">deploy.yml</tspan><tspan x="1780.0" dy="16">staging ✓</tspan><tspan x="1780.0" dy="16">prod ✓</tspan></text>
<line x1="1780" y1="826" x2="1780" y2="750" class="ar " marker-end="url(#a)"/>
<rect x="1728" y="828" width="104" height="44" rx="6" class="bx "/>
<text x="1780.0" y="847.0" text-anchor="middle" class="bt"><tspan x="1780.0" dy="0">release lead</tspan><tspan x="1780.0" dy="16">OKs prod</tspan></text>
<rect x="1852" y="357" width="76" height="26" rx="4" class="tag"/>
<text x="1890" y="375" text-anchor="middle" class="bt"><tspan x="1890" dy="0">v1.4.0</tspan></text>
<text x="1890" y="348" text-anchor="middle" class="m"><tspan x="1890" dy="0">tag → e4a77f2</tspan></text>
<rect x="1840" y="563" width="100" height="44" rx="6" class="bx "/>
<text x="1890.0" y="582.0" text-anchor="middle" class="bt"><tspan x="1890.0" dy="0">Release</tspan><tspan x="1890.0" dy="16">v1.4.0</tspan></text>
<line x1="2000" y1="360" x2="2000" y2="261" class="ar " marker-end="url(#a)"/>
<text x="2008" y="334" text-anchor="start" class="cm"><tspan x="2008" dy="0">git pull</tspan></text>
<circle cx="2000" cy="250" r="7" class="dot dk"/>
<text x="2010" y="270" text-anchor="start" class="m"><tspan x="2010" dy="0">main =</tspan><tspan x="2010" dy="16">e4a77f2</tspan></text>
<circle cx="2000" cy="110" r="7" class="dot do"/>
<text x="2000" y="94" text-anchor="middle" class=""><tspan x="2000" dy="0">up to date</tspan></text>
<text x="2000" y="176" text-anchor="middle" class="cm"><tspan x="2000" dy="0">branch -D</tspan><tspan x="2000" dy="16">feature/42</tspan></text>
</svg></div><figcaption>Time runs left to right. Blue is the feature branch, solid line is protected main. The yellow dot is the only way code reaches main: a squash merge of an approved PR with green checks. Scroll sideways to see the full chart.</figcaption></figure>

## Set up the org repo

An org admin creates the repo once. Everything that makes it an organisational repo, not a personal one, lives here: team permissions, branch rules, owners and automation.

<a id="s1"></a>

### 1. Create the repo inside the org and lock down main

The repo belongs to acme-corp, not a person. Access comes from teams. A ruleset on main means nobody, admins included, pushes to it directly: every change arrives through a reviewed PR with green CI.

```bash
$ gh repo create acme-corp/payments-api --private --add-readme
✓ Created repository acme-corp/payments-api on GitHub
$ gh api -X PUT orgs/acme-corp/teams/payments/repos/acme-corp/payments-api \
    -f permission=push
```

Ruleset (Settings → Rules → Rulesets → target: default branch): require a pull request, 1 approval, review from Code Owners, status check `ci / test`, block force pushes and deletions.

```text
# .github/CODEOWNERS  (who must review what)
*            @acme-corp/payments
/billing/    @maya-r
```

```yaml
# .github/workflows/ci.yml  (runs on every PR)
name: ci
on:
  pull_request:
    branches: [main]
jobs:
  lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: pip install ruff && ruff check .
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with: { python-version: "3.12" }
      - run: pip install -r requirements.txt
      - run: pytest -q
```

## Get it on your laptop

Cloning copies the full history into a hidden .git folder and wires up a remote called origin. Work starts from an issue, on a branch named after it.

<a id="s2"></a>

### 2. Clone

You now have three places a file can be: the working tree (files you see), the staging area (the next commit being assembled) and the local repo (commits).

```bash
$ git clone git@github.com:acme-corp/payments-api.git
Cloning into 'payments-api'...
$ cd payments-api && git remote -v
origin  git@github.com:acme-corp/payments-api.git (fetch)
origin  git@github.com:acme-corp/payments-api.git (push)
```

<a id="s3"></a>

### 3. Open an issue, then branch from it

A branch is a movable pointer to a commit; creating one copies nothing. Issue number in the name keeps the trail linked.

```bash
$ gh issue create --title "Add refund endpoint" --label feature
https://github.com/acme-corp/payments-api/issues/42
$ git switch -c feature/42-refund-endpoint
Switched to a new branch 'feature/42-refund-endpoint'
```

## Make a change

Edits sit in the working tree until you choose what goes into a commit. Nothing has left your laptop yet.

<a id="s4"></a>

### 4. Edit files

Git notices the changes but records nothing.

```bash
$ git status --short
 M app/refunds.py
?? tests/test_refunds.py
```

<a id="s5"></a>

### 5. Stage

git add copies the current version of those files into the staging area. The column moves from right to left in the status output.

```bash
$ git add app/refunds.py tests/test_refunds.py
$ git status --short
M  app/refunds.py
A  tests/test_refunds.py
```

<a id="s6"></a>

### 6. Commit

A commit is a full snapshot plus author, message and a pointer to its parent. Its ID (a1f3c9e) is a hash of all of that.

```bash
$ git commit -m "Add POST /refunds endpoint (#42)"
[feature/42-refund-endpoint a1f3c9e] Add POST /refunds endpoint (#42)
 2 files changed, 64 insertions(+), 3 deletions(-)
$ git log --oneline -2
a1f3c9e (HEAD -> feature/42-refund-endpoint) Add POST /refunds endpoint (#42)
5d0b2e1 (origin/main, main) Initial commit
```

## Share it

Pushing creates the branch on GitHub. The PR is a request to move that branch's commits into main, and it's where checks, review and discussion attach.

<a id="s7"></a>

### 7. Push the branch

-u links your local branch to origin's copy, so later pushes and pulls need no arguments.

```bash
$ git push -u origin feature/42-refund-endpoint
 * [new branch]      feature/42-refund-endpoint -> feature/42-refund-endpoint
branch 'feature/42-refund-endpoint' set up to track 'origin/feature/42-refund-endpoint'.
```

<a id="s8"></a>

### 8. Open the pull request

"Closes #42" will auto-close the issue on merge. CODEOWNERS matches the changed paths and requests @maya-r automatically.

```bash
$ gh pr create --base main --title "Add refund endpoint" --body "Closes #42"
https://github.com/acme-corp/payments-api/pull/57
```

## Checks and review

Every push to the PR branch re-runs CI. The PR stays blocked until checks pass and a code owner approves.

<a id="s9"></a>

### 9. CI runs on the PR

The pull_request event starts ci.yml on a fresh GitHub-hosted runner. A failing required check blocks the merge button.

```bash
$ gh pr checks 57
Some checks were not successful
1 failing, 1 successful, 0 skipped, and 0 pending checks

X  ci / test   1m12s
✓  ci / lint   18s
```

<a id="s10"></a>

### 10. Code owner requests changes

Review comments attach to lines of the diff. "Request changes" blocks merging until that reviewer approves.

```bash
$ gh pr view 57 --comments
maya-r requested changes
  app/refunds.py:41  Reject refunds above the original charge.
```

<a id="s11"></a>

### 11. Fix, commit, push again

Same loop as steps 4–7. The new commit lands on the PR automatically and CI re-runs.

```bash
$ git add app/refunds.py
$ git commit -m "Cap refund at charge amount"
[feature/42-refund-endpoint b7e2d40] Cap refund at charge amount
$ git push
   a1f3c9e..b7e2d40  feature/42-refund-endpoint -> feature/42-refund-endpoint
```

## Keep up with main

While you worked, a teammate merged PR #55 (c9d01a3). Rebasing replays your commits on top of the new main, so the PR is tested against what main actually is now.

<a id="s12"></a>

### 12. Fetch, rebase, force-push safely

Replayed commits get new parents, so new IDs (3e81f0c). The remote branch must be overwritten: --force-with-lease does that only if nobody else pushed to it since your last fetch. On a conflict: fix the files, git add, git rebase --continue.

```bash
$ git fetch origin
   5d0b2e1..c9d01a3  main       -> origin/main
$ git rebase origin/main
Successfully rebased and updated refs/heads/feature/42-refund-endpoint.
$ git push --force-with-lease
 + b7e2d40...3e81f0c feature/42-refund-endpoint -> feature/42-refund-endpoint (forced update)
```

## Merge and ship

Approval plus green checks unlocks the merge. Merging to main is itself an event that triggers deployment.

<a id="s13"></a>

### 13. Approve

Run by the reviewer. The PR now shows as mergeable.

```bash
$ gh pr review 57 --approve
✓ Approved pull request acme-corp/payments-api#57
```

<a id="s14"></a>

### 14. Squash-merge

Both commits collapse into one new commit on main (e4a77f2), so main reads as one line per PR. The feature branch is deleted; nothing is lost because main holds the result. The ruleset is why the shortcut fails:

```bash
$ gh pr merge 57 --squash --delete-branch
✓ Squashed and merged pull request acme-corp/payments-api#57 (Add refund endpoint)
✓ Deleted remote branch feature/42-refund-endpoint

$ git push origin main          # trying to skip the PR
remote: error: GH013: Repository rule violations found for refs/heads/main.
remote: - Changes must be made through a pull request.
 ! [remote rejected] main -> main (push declined due to repository rule violations)
```

<a id="s15"></a>

### 15. Deploy from main

deploy.yml listens for pushes to main. The production environment is configured to wait for a required reviewer before the job runs.

```yaml
# .github/workflows/deploy.yml
name: deploy
on:
  push:
    branches: [main]
jobs:
  staging:
    runs-on: ubuntu-latest
    environment: staging
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/deploy.sh staging
  production:
    needs: staging
    runs-on: ubuntu-latest
    environment: production   # required reviewer: release lead
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/deploy.sh production
```

```bash
$ gh run watch
✓ main deploy · 1m48s
  ✓ staging
  ✓ production
```

<a id="s16"></a>

### 16. Tag a release

A tag is a fixed name for one commit. The release adds notes built from merged PR titles.

```bash
$ gh release create v1.4.0 --target main --generate-notes
https://github.com/acme-corp/payments-api/releases/tag/v1.4.0
```

<a id="s17"></a>

### 17. Everyone syncs

Pull fast-forwards your main to e4a77f2. Use -D, not -d: the squash made a new commit, so git can't see your old branch commits inside main.

```bash
$ git switch main
$ git pull --prune
Updating 5d0b2e1..e4a77f2
Fast-forward
$ git branch -D feature/42-refund-endpoint
Deleted branch feature/42-refund-endpoint (was 3e81f0c).
```

## Under the hood

### Git vs GitHub

Git is the version-control program on your laptop. GitHub hosts a copy (origin) and adds what git lacks: orgs and teams, PRs, reviews, rulesets and Actions. Rules are enforced on GitHub at push and merge time, never locally.

### origin/main is a cache

It's your laptop's last-known copy of GitHub's main. It only moves when you fetch or pull, which is why step 12 starts with a fetch.

### Why commit IDs change on rebase

A commit ID hashes the snapshot plus its parent. New parent, new ID: b7e2d40 became 3e81f0c, and the remote needed a force-push to accept the rewrite.

### Merge styles

Squash: one new commit per PR, clean history (used here). Merge commit: keeps every commit plus a join commit. Rebase merge: replays the commits onto main. Orgs usually choose one in the repo settings.
