# AI Dev Toolbox

The skills and helper agents we work with at [Quiet Signal Labs](https://quietsignallabs.com), kept in one place.

The toolbox is meant to be used from every folder on a machine and from more than one AI agent: Claude Code, Codex and Gemini. Each skill is written once, in the shared skill format (a folder with a `SKILL.md` file), so it does not have to be rewritten for each agent.

## How it is laid out

The toolbox is a set of projects. Each project is one folder at the top level, and every project has the same structure inside.

```
ai-dev-toolbox/
├── README.md              this file
├── .claude-plugin/        the list of projects, which Claude Code reads
├── project-one/
│   ├── README.md
│   ├── skills/
│   ├── agents/
│   ├── docs/
│   ├── .claude-plugin/
│   └── .codex-plugin/
└── project-two/
    └── (the same structure)
```

## What is inside a project

| Part | What it holds |
|---|---|
| `README.md` | What the project is for and how to use it. |
| `skills/` | One folder per skill. Each has a `SKILL.md` that tells the agent what the skill is for and how to do it. |
| `agents/` | Helper agents that a skill can hand part of a job to. |
| `docs/` | Notes on how each agent connects to the project. |
| `.claude-plugin/` | The label Claude Code reads. |
| `.codex-plugin/` | The label Codex reads. |

## Where it stands

Just started. The structure is decided and the first project is still to come.
