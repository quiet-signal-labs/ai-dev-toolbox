# AI Dev Toolbox

The skills and helper agents we work with at [Quiet Signal Labs](https://quietsignallabs.com), kept in one place.

The toolbox is meant to be used from every folder on a machine and from more than one AI agent: Claude Code, Codex and Gemini. Each skill is written once, in the shared skill format (a folder with a `SKILL.md` file), so it does not have to be rewritten for each agent.

This README is the map. Anyone working in this repo, a person or an AI agent, follows the structure below.

## The structure

The toolbox is a set of projects. Each project is one folder at the top level, and every project has the same structure inside.

```
ai-dev-toolbox/                  the toolbox
├── README.md                    this map
├── .claude-plugin/              the list of projects, which Claude Code reads
│
├── project-1/                   one folder per project
│   ├── README.md                what this project is for
│   ├── skills/                  one folder per skill, each with a SKILL.md
│   ├── agents/                  helper agents
│   ├── docs/                    notes for this project
│   ├── .claude-plugin/          this project's label for Claude Code
│   └── .codex-plugin/           this project's label for Codex
│
├── project-2/                   the same structure inside
│   └── ...
│
└── project-N/                   the same structure inside
    └── ...
```

## The projects

| Project | What it is for |
|---|---|
| [`plugins/`](plugins/) | Where we make plugins. Nothing in it yet. |
| [`dev/`](dev/) | Skills for development work. |

## What is inside a project

| Part | What it holds |
|---|---|
| `README.md` | What the project is for and how to use it. |
| `skills/` | One folder per skill. Each has a `SKILL.md` that tells the agent what the skill is for and how to do it. |
| `agents/` | Helper agents that a skill can hand part of a job to. |
| `docs/` | Notes for this project, such as how each agent connects to it. |
| `.claude-plugin/plugin.json` | The label Claude Code reads. |
| `.codex-plugin/plugin.json` | The label Codex reads. |

## Adding a project

1. **Make the folder.** Put it at the top level and name it for the project, in lowercase words joined by hyphens. Keep the name short: Claude Code puts it in front of every skill, as `/project-name:skill-name`.

2. **Give it every part in the table above.** All projects have the same structure, even when a part has nothing in it yet. Git does not keep an empty folder, so put an empty file named `.gitkeep` in any part that is still empty.

3. **Write the two labels.** Both use the folder's name.

   `.claude-plugin/plugin.json`

   ```json
   {
     "name": "project-name",
     "description": "One sentence on what this project is for.",
     "author": { "name": "Quiet Signal Labs", "url": "https://quietsignallabs.com" }
   }
   ```

   `.codex-plugin/plugin.json`

   ```json
   {
     "name": "project-name",
     "version": "0.1.0",
     "description": "One sentence on what this project is for.",
     "author": { "name": "Quiet Signal Labs" },
     "skills": "./skills/"
   }
   ```

4. **Add the project to the list.** In the root `.claude-plugin/marketplace.json`, add an entry to `plugins`:

   ```json
   {
     "name": "project-name",
     "source": "./project-name",
     "description": "One sentence on what this project is for."
   }
   ```

5. **Add it to the table of projects** in this README.

6. **Check it.** Run `claude plugin validate .` from the root, then again from inside the project folder.

## Rules

- **This repo is public.** Nothing with a key, a password, an account number or a personal detail goes in.
- **Write skills in plain language.** Say what to do, not which agent's tool to do it with, so the same skill works in every agent.
- **One structure.** A project never gets a part the others do not have. If a new part is needed, add it to this map first.

## Where it stands

Just started. Two projects exist: `plugins` is empty, and `dev` holds its first skill, `audit-skill-master`. The toolbox has not yet been connected to any agent, and the Codex label above has not been tried.

## Credits

The skills in this toolbox are inspired by [pstack](https://github.com/cursor/plugins/tree/main/pstack) by poteto (Lauren Tan), in combination with our own work.
