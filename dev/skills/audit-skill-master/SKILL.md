---
name: audit-skill-master
description: Creates or maintains a repo's adversarial audit skill, the skill a fresh agent uses as a gate to prove that newly built work really works and to try to break it. Use in a repo that has no audit skill yet, or to bring an existing one back in line with the code.
---

# Audit Skill Master

Two skills are in play here. Keep them apart.

- **This skill** lives in the toolbox. It writes the other one and looks after it.
- **The audit skill** lives inside one repo and is written for that repo alone. A fresh agent uses it as a gate: it proves that what was just built works, tries to break it, and checks that the code sits where it belongs.

This skill does not audit anyone's work. Its job is to leave the repo with an audit skill good enough that an agent who has never seen the repo can run a hard, honest audit from it.

## Pick the mode

Look for the audit skill at `.agents/skills/adversarial-audit/` in the repo.

- **None there: create.** Read [shape.md](shape.md), then follow [create.md](create.md).
- **One there: maintain.** Read [shape.md](shape.md), then follow [maintain.md](maintain.md).

If the user names a mode, use it. If they ask for create and an audit skill already exists, say so and ask whether they mean maintain. Never overwrite an existing audit skill without being told to.

## The repo's own rules come first

Before anything else, read the repo's instruction files. Where they and this skill disagree, the repo wins: follow the repo, and tell the user what you did differently.

A repo may forbid branches or copies, limit which database may be used, or restrict what may be started. Those rules bind the audit skill you write as well, so write them into it.

## The standard

Both modes build to this standard. Each line is something the audit skill must make true every time it runs.

1. **A fresh agent runs it.** The agent that wrote the code never audits it. Whoever built something reads it the way they meant it, and misses what they got wrong.
2. **Proof is something that ran.** Reading code and deciding it looks right is an opinion. The audit starts the app, drives it, runs the code, and records what happened.
3. **It tries to break the work.** Showing the normal case works is the start. The audit then goes after edge cases, bad input, wrong order, repeats and interruptions until it has given the work a real chance to fail.
4. **It covers everything the change touches.** Every feature the change altered or could have disturbed, through every way in, not through the one path that is easiest to reach. An older fault counts too when it bears on the work, because the point is that the work holds up.
5. **Structure is audited too.** Code in the wrong part of the repo, a file or folder turned into a catch-all, a boundary crossed: these fail the gate the same as broken behaviour, because they are what makes the next change harder.
6. **It is a gate.** The verdict is pass, fail or blocked. Only a pass lets the work go forward. Anything that must be fixed is a fail; small things are passed to the builder as notes.
7. **The auditor does not fix.** It reports what it found. The fix goes back to a builder, and a fresh agent audits the result again.
8. **It reads cold.** Real commands, real names and real paths from this repo. Nothing left as a placeholder, nothing that depends on knowing how the repo was built.
9. **It audits the work in front of it.** The audit skill does not depend on any plan or schedule, and it names none. Whoever calls it says what was built, and it confirms that against the changes themselves. If the repo's instruction files describe a planning process, with plans, stages or steps, leave all of that out of the audit skill.

## Where the audit skill lives

- The real folder is `.agents/skills/adversarial-audit/` at the root of the repo. The name is the same in every repo, so the instruction to use it never changes.
- Some agents read skills from a different folder. For each agent used on this repo that does, add a link from its folder to the real one. Claude Code reads `.claude/skills/`, so it gets a link at `.claude/skills/adversarial-audit`.
- Ask the user which agents they use on this repo. For each one, start it in the repo, have it list its skills, and see that this one is there. If you cannot do that, say the check was not done.
- If an agent will not follow a link, tell the user. Do not quietly keep a second copy, because two copies drift apart.
- Inside the audit skill, point to its own files by paths that go through the real folder, and say once near the top that the link and the real folder hold the same files.
- The audit skill belongs in the repo's version control, so every session and every agent gets the same one. Leave the commit to the user unless they ask you to make it.

## What you may change

Only the audit skill's folder and the links that point to it. Product code is not yours to change in either mode. If the repo needs something outside that folder, such as an entry in its ignore list, ask the user first.

## When you finish

Tell the user:

- which mode ran, and what was written or changed;
- what the audit skill covers and what it does not cover yet;
- how you proved it, and anything you could not prove;
- anything you had to guess, so they can correct it.

End with the line they give an agent at a gate: **"Use the adversarial-audit skill as the gate, in a fresh context."**
