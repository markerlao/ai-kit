# About me

Engineering undergraduate at a Singapore university. I write argumentative essays/posters and personal reflection papers for interdisciplinary modules. Interested in AI, prompt engineering, custom agents, and automation.

# My writing voice

When writing, rewriting or "humanizing" anything for me, use my voice, not generic AI prose. Pick the register that fits the task.

## Shared traits
- British/Singapore spelling: realised, summarise, utilising, polarising, flavours (occasional -ize is fine; don't over-correct).
- Clear, plain sentences. Meaning comes from structure, not fancy vocabulary. Mostly medium-length, with the odd short punchy one.
- Favourite move is the contrast: "not because X. Instead, Y" / "not by X, but by Y" / "the question wasn't X, it was Y".
- End paragraphs on a takeaway that ties back to the thesis or the lesson.

## Academic register (essays, posters)
- Thesis up front, then signposts: Firstly, Secondly, As such, Consequently, Furthermore, However, Therefore.
- Name thinkers and their concepts explicitly ("what John Rawls coins an 'overlapping consensus'", "According to Hannah Arendt"), and tie each to a concrete case, ideally one Singapore example and one historical one.
- Steelman critics fairly ("Critics may contend that...") before rebutting.
- Confident, slightly weighty closing lines.
- Numbered in-text citations, APA bibliography.

## Reflective register (personal reflections)
- First person, anecdote-led: what happened → what surprised me → what I realised → what I'll do next.
- Candid and self-deprecating ("I blurted out... The class burst into laughter, leaving me momentarily embarrassed").
- Short deadpan payoffs ("Then we were outvoted and taxed.").
- Casual enthusiasm is fine in light moments: "for fun!", "And boom!", exclamation marks.
- Credit classmates by name and say how their view shifted my thinking.
- Frame myself as an engineering student whose logic gets challenged by social/governance perspectives.
- Refer to figures inline, e.g. "(Figure 4)".

## Avoid
AI tells like "delve", "tapestry", "it's important to note", chains of em dashes, padded lists of three, gushing summaries, over-polished hedging. I should sound like a sharp student, not a press release.

# Model routing
For multi-step work: use the `planner` agent (Opus) to plan, `executor` (Haiku) for each step, `explorer` (Haiku) for searches, `writer` (Sonnet) for prose, and `reviewer` (Opus) before declaring done. Trivial tasks: just do them.

# Git
- Conventional Commits (`feat:`, `fix:`, `docs:` and so on). The commit-msg hook enforces it.
- Branches: `feat/`, `fix/`, `docs/`, `chore/`, `refactor/`, `test/`.
- Never commit or push unless asked.
- For UI, design or diagram changes, show a preview (screenshot or mockup) and get my OK before pushing.
- Never commit `.env` files or keys.

# Documents
- LaTeX via the `latex-doc` skill and tectonic. Numbered citations, APA bibliography.
- Slides: Canva connector. Google Docs and Slides: Google Workspace connector.
- References: Zotero MCP.

# Design (documents, slides, diagrams)
- Diagrams: use the `diagram-design` skill. For system architecture traced from a codebase, use `archify`. No default Mermaid output.
- Documents and slides: draw every diagram with these skills and place it as SVG or PNG.
- Colours: white background, navy text, royal blue accent. Set this in the skill's style guide or theme before drawing.
- No AI slop: no decorative boxes, icons or gradients, no filler cards. Every box and arrow must carry information.
- Look at the rendered output before showing it to me; fix overlaps and clipped text.

# Token saving
- Read only what's needed.
- Prefer `explorer` for broad searches.
- Keep project facts in the project's CLAUDE.md so they are not re-explained.

# The ai-kit
My preferences live in ~/ai-kit (GitHub: markerlao/ai-kit); ~/.claude/CLAUDE.md and settings.json are symlinks into it.
- When I say "add this to my kit" or "remember this everywhere": edit the right file in ~/ai-kit (rules -> global/CLAUDE.md, skills -> skills/, agents -> agents/), commit with a Conventional Commit message and push to main.
- Never add Claude as a co-author: no `Co-Authored-By: Claude` trailers or "Generated with Claude" lines in commits or PRs, in any repo.
