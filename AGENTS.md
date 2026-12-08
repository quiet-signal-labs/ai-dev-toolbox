# Working in this toolbox

Read [README.md](README.md) before you change anything. It is the map: how the toolbox is laid out, what goes in a project, and the steps for adding one. Follow it.

## Rules

- **This repo is public.** Nothing with a key, a password, an account number, a personal name or a path from someone's machine goes in, including in commit messages.
- **Commits carry the Quiet Signal Labs name.** This folder's own git settings already do that. Do not change them, and do not commit under a personal name.
- **Keep to the structure.** Every project has the same parts. If something new is needed, add it to the map in the README first.
- **Write skills in plain language.** Say what to do, not which agent's tool to do it with, so the same skill works in every agent.
- **One name, one skill.** A skill's name must be different from every other skill in the toolbox, whichever project it is in.

## After adding, renaming or removing a skill

1. Add it to the table in its project's README.
2. Run `./link-agents.sh` from the root. It gives each agent on the machine a link to every skill here.
3. Run `claude plugin validate .` from the root.

## Before you finish

Say what you changed and what you did not test. Commit and push only when asked.
