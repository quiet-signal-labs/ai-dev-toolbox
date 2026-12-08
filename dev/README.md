# Dev

Skills for development work.

## The skills

| Skill | What it does |
|---|---|
| [`audit-skill-master`](skills/audit-skill-master/) | Creates or maintains a repo's adversarial audit skill: the skill a fresh agent uses as a gate to prove that newly built work really works and to try to break it. |

## How audit-skill-master is used

1. Open the repo you are building in.
2. Run `audit-skill-master` there. It studies the repo and writes an audit skill for that repo alone, with a map of its features and of which part of the repo owns what.
3. At each gate, tell a fresh agent to use that audit skill. It proves the new work, tries to break it, checks the structure, and returns pass, fail or blocked.
4. Run `audit-skill-master` again whenever the repo has moved on, to bring the audit skill back in line.

Where it stands: create mode has been run once on a real repo, and the audit skill it wrote was then used by a fresh agent as a gate. Maintain mode has not been run yet.

Its structure is inspired by two skills in [pstack](https://github.com/cursor/plugins/tree/main/pstack) by poteto (Lauren Tan): `create-verification-skill` and `maintain-verification-skill`. The way of auditing is our own.

The structure of this folder is explained in the [toolbox map](../README.md).
