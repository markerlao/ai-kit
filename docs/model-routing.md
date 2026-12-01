# Model routing

Work is split across agents by cost and difficulty. Opus plans and reviews, Haiku does the cheap mechanical work, and Sonnet writes prose.

## Agents

| Agent | Model | Tools | Use when |
|-------|-------|-------|----------|
| `planner` | opus | Read, Grep, Glob, Bash, WebSearch | A task has several steps and needs breaking down |
| `executor` | haiku | Read, Write, Edit, Bash, Grep, Glob | Running one well-specified step from a plan |
| `explorer` | haiku | Read, Grep, Glob, Bash | Searching files or code, returning conclusions |
| `writer` | sonnet | Read, Write, Edit | Drafting or rewriting essays, posters, reflections |
| `reviewer` | opus | Read, Grep, Glob, Bash | Checking a diff or output against the plan |

## Flow

```
planner (opus)  ->  executor (haiku) x N  ->  reviewer (opus)
     |                     |
     |               explorer (haiku) for searches
     |
writer (sonnet) for any prose step
```

1. The planner writes a numbered plan. Each step names its agent.
2. Executors run one step each and report the check result.
3. The reviewer checks the result before you call the work done.

Trivial tasks skip the flow. Just do them.

## How to call

Name the agent in your prompt:

```
use the planner agent to break down adding CSV export
use the explorer agent to find where settings are loaded
use the writer agent to redraft section 2 in the reflective register
```

## Why

- Haiku is the cheapest model, so it takes the bulk of the execution.
- Opus costs more, so it only handles planning and review, where judgement matters.
- Sonnet handles prose, where the voice needs to be good but no deep planning is required.

## Changing a model

Edit the `model:` line in the agent's file, for example `agents/executor.md`. Save the file. The symlinked config picks it up without a reinstall.
