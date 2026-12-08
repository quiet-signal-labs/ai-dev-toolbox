# The shape of the audit skill

Every repo's audit skill has the same parts in the same places. An agent that has used one can find its way around any other.

```
adversarial-audit/
├── SKILL.md              the gate: who runs it, the steps, the verdict
├── running.md            how to start, check, drive, observe and clean up this repo's app
└── map/
    ├── README.md         the index, and when the map was last confirmed
    ├── ownership.md      which part of the repo owns what, and where new code goes
    └── features/
        └── <feature>.md  one file per feature
```

Fill every part from this repo. Use its real commands, names and paths. If you do not know something, find out or ask; do not leave a gap for the auditor to fill.

Three rules hold for everything you write in it:

- **Paths start at the root of the repo.** Use no path that exists on only one machine, so the skill works wherever the repo is checked out.
- **Values that change with each run are named once.** A run id, a port, the changes under audit: set them at the top of a block and use the names below. Everything else is written out in full.
- **Every command has been run exactly as written,** with the kinds of values an auditor will give it.

## SKILL.md

Frontmatter: `name: adversarial-audit`, and a `description` that names this repo's app and says it is the gate for proving and trying to break newly built work.

Then these sections, in this order.

### 1. Who runs this

A fresh agent that did not write or change the code under audit. Open with an instruction to that effect: an agent that built the work stops here and hands the audit to a fresh one.

### 2. What is under audit

How the auditor settles what it is auditing:

- Take what it was told was built as a claim, not a fact.
- Read the changes themselves, using the repo's change history, to see what was really altered.
- From the map, list every feature the change touches or could have disturbed, and every area of the repo it reaches.
- If the change touches something the map does not cover, audit it anyway and report the gap.
- The audit runs the code as it stands now. If the work is not the latest change, list what changed afterwards in the same files and say that today's code is what was proven.
- If a later change has replaced the work, there is nothing left to audit. Say so; the verdict is blocked.

### 3. Structure audit

Check each new or changed file against `map/ownership.md`:

- Is it in the area that owns that kind of code?
- Does it reach into another area in a way the map does not allow?
- Has a file or folder started doing more than one job, or become the place where unrelated code piles up?
- Could the next thing of the same kind be added beside this one, or would it mean rewriting this one or growing one central file?
- Does it add to anything listed as known debt?

If the change is too large to check every file, say exactly which files were checked. The rest is not passed.

### 4. Behaviour audit

For each affected feature, using its file in `map/features/` and the steps in `running.md`:

- **Prove it.** Run every proof step, through every way in the file lists.
- **Break it.** Run every attack the file lists.
- **Go further.** Think up attacks that fit this particular change and run those too. The listed attacks are the floor.

### 5. Evidence

For each thing proven or broken: what was done, the exact command or action, what was seen, and where the record is kept (output, screenshot, log, stored value).

- Name the folder evidence goes in, and keep it out of version control. Ask the user where it should live so that it outlasts a restart.
- Each run gets its own folder and each step its own record, so nothing overwrites an earlier one.
- Evidence can hold passwords and sign-in tokens. They stay in the evidence folder and are never quoted in a report.
- The report is a file in the run's folder. If the auditor cannot write it, the same report goes in its reply.

### 6. Verdict

Size every finding first.

- **Must fix.** The work does not do what was claimed, something broke under attack in a way a user could meet, data, money or access is at risk, or code sits where it does not belong.
- **Note.** Small and safe to leave: it does not stop the work doing its job. The builder is told and decides what to do with it.

If you cannot tell which a finding is, call it must fix and say why you were unsure.

Then give the verdict.

- **Pass.** Every affected feature was proven and survived every attack, and nothing must be fixed. A pass can carry notes.
- **Fail.** At least one finding must be fixed. List each one with its evidence.
- **Blocked.** The audit could not be completed. Say exactly what stopped it. Blocked is not a pass.

**Older faults.** A fault that was there before the work still counts when it bears on the work: the new code depends on it, or it stops the work doing what was claimed. The audit exists to show that the work holds up, not only that the new lines are right. Size an older fault like any other finding and mark it as older, so the builder knows the new code was sound and what else has to be fixed for the work to hold. Follow such faults back as far as the link to the work is plain, and stop where it is not. An older fault with no bearing on the work goes on a separate list and does not change the verdict.

After a fail, every must-fix finding goes back to a builder, older ones included, and a fresh agent runs the audit again.

### 7. What the auditor must not do

- Change product code.
- Soften a proof step or an attack so that it passes.
- Count something it could not reach as proven.
- Stop, restart or delete anything it did not start itself.

After these, restate the repo's own rules that bind an audit, such as which database may be used and whether copies of the code are allowed.

## running.md

How to work this repo's app. Every command is one the auditor can paste and run.

- **Start.** The command that starts the app for an audit, from a clean state, including any setup of data. Each run gets data of its own, never a shared database or folder. How to tell the app is ready to use, which is more than the process being up.
- **What is stood in for.** If the documented way to start the app needs a production service, a secret or an outside provider, do not use it. Use the repo's own test set-up that stands in for them, and list here what is replaced. The audit cannot prove anything that is replaced.
- **Health check.** One check that changes nothing and answers whether this instance is fit to audit: running, started by this audit, and running the code now in the repo. To make that checkable, the start step records what it started and a mark of the code at that moment, and the health check compares both.
- **Drive.** How to act on the app the way a user does. Use what the repo already has before adding anything. Prefer handles that stay stable, such as labels, names and routes, over positions on a screen.
- **Observe.** What can be captured as evidence and how: screens, output, responses, logs, stored data.
- **Side by side.** Whether two instances can run at once without sharing state, and how. If they cannot, say so.
- **Clean up.** How to remove what the audit started and created. Evidence is never cleaned up.
- **Helpers.** Any script the audit skill ships, with how to call it. Helpers live in the repo, so they must pass the repo's own checks, such as its lint.

If the repo runs several apps or processes, cover the ones the mapped features need and list the rest under "Not covered yet" in the map.

If the repo has no app to drive, such as a library, this file says how to run the real code directly: the commands, the calls, the inputs. Reading the code is still not proof.

## map/README.md

- One paragraph on what this repo is.
- The index: every feature file and what it covers.
- **Last confirmed:** the commit and date at which the map was last checked against the code.
- **Not covered yet:** features and areas the map leaves out, so nobody mistakes silence for coverage.
- The starting state every proof step assumes.

## map/ownership.md

The structure of the repo as it is meant to be.

- **Areas.** For each main folder or module: what it owns, what it must not do, and which other areas it may depend on.
- **Where new code goes.** For each kind of thing this repo gets more of (a screen, an endpoint, a job, a data type), the place it belongs.
- **Signs of dumping.** In this repo's own terms: what a file or folder looks like once it has become a catch-all.
- **Growth points.** Where the repo is expected to grow, and how adding the next one is meant to work.
- **Known debt.** Places where the code today breaks this structure. They are listed so the auditor does not fail work for old problems, and does fail work that adds to them.
- **Unsettled.** Places where you could not tell whether the code or the intended structure is right, each with the question for the user. The auditor reports work that touches them and does not rule on them.

Write the structure as intended, not as an excuse for whatever the code does now. Take it from the repo's own instruction files and docs first, then from the code, and ask the user where the two disagree.

## map/features/<feature>.md

One file per feature, written from the user's side.

- A title and one paragraph on what the user can do.
- **Behaviours.** Each thing the feature does, with a short id.
- **Ways in.** Every route a user can take to reach it.
- **Starting data.** What must exist before the steps can run, and how a helper creates it.
- **Proving it.** Steps that pair an action with the exact command and the result that must be seen. Include what must be true beyond the screen: the value stored, the file written, the message sent.
- **Breaking it.** Attacks chosen for this feature, each with the safe result expected. Take the safe result from what the code and the docs say should happen, never from what you watched the app do. What it does today may be the fault.
- **Owned by.** The areas in `ownership.md` that hold its code.
- **Traps.** Things that waste an audit or make its result wrong.

### Choosing attacks

Start from this list and keep the ones that can bite this feature:

- Empty, oversized or malformed input.
- Values at the edges: zero, one, the maximum, one past it.
- The same action twice, or twice quickly.
- Steps in the wrong order.
- Two users or two processes at once.
- An interruption part-way: closed, reloaded, restarted, connection lost.
- The wrong user, or no permission.
- Something it depends on being slow, missing or failing.
- Old, partial or missing data.
- Cancel and undo paths.
