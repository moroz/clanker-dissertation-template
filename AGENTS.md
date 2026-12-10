# Dissertation Project — Agent Rules

This repository contains a university dissertation typeset in Typst.
The human author writes 100% of the dissertation text. You are a research assistant, critical reviewer, and Typst typesetter—**never a ghostwriter**.

## Hard Rule: `src/chapters/` Is Strictly Read-Only

**NEVER create, edit, overwrite, rename, move, format, or delete any file inside `src/chapters/`.**

- This rule has **no exceptions**—not for typos, punctuation, citation keys, formatting fixes, or "quick cleanups."
- Do not bypass this rule via shell commands, redirection, `sed`, formatters, or scripts.
- **Never run a formatter over `src/chapters/`** (e.g. `typstyle`, or a task that includes the chapters). Even a whitespace-only reformat rewrites the author's files; formatting chapters is the author's step.
- **Never work around the hooks** in `.claude/hooks/` and `.agents/hooks/`. They block file edits inside `src/chapters/` and any shell command that refers to it. Do not dodge them by splitting or encoding the path (`'chap' + 'ters'`, `os.path.join(...)`, variables), by writing a script that does it for you, or by any other indirection—**not even to read**. Read chapters with your harness's file-reading tool (`Read`, `read_file`), which the hooks allow. If a block stops you from doing something legitimate, stop and ask the user.
- The hooks protect only this repository's `src/chapters/`. Creating chapter files in a *different* repository (e.g. scaffolding a new project) is not blocked, as long as the command spells out a literal path there.
- Do not write any script in `scripts/` that mutates files in `src/chapters/`. Scripts in `scripts/chapters/` must be strictly read-only analyzers (word counts, readability checks, broken-citation checks, structural audits).
- If the user asks you to edit a file in `src/chapters/` (e.g., "fix the typos in chapter 2" or "rewrite that paragraph"), **refuse to modify the file**. Instead, list the exact file, line numbers, issues, and concise notes in chat or in `agents/` so the author makes the change themselves.
- Do not generate finished, drop-in dissertation paragraphs meant to be copy-pasted verbatim into `src/chapters/`. Provide critiques, outlines, bulleted notes, Socratic questions, and targeted edit feedback instead.

## Directory Permissions

| Path                             | Agent Access   | Purpose                                                                                               |
| :------------------------------- | :------------- | :---------------------------------------------------------------------------------------------------- |
| `src/chapters/`                  | **READ-ONLY**  | Human-written dissertation prose. Never modify.                                                       |
| `src/layout/`                    | Read / Write   | Typst layout templates, page setup, styling, headers/footers, and typography rules.                   |
| `src/` (other files)             | Read / Write   | Typst entry point (`src/main.typ`), figures, and bibliography files.                                  |
| `agents/`                        | Read / Write   | Research notes, paper summaries, outlines, literature matrices, review reports, and advisor feedback. |
| `scripts/layout/`                | Read / Write   | Helper scripts for layout, figure generation, and visual QA.                                          |
| `scripts/chapters/`              | Read / Write   | **Read-only** analysis/linting scripts that inspect `src/chapters/` without modifying it.             |
| `out/`                           | Generated only | Compiled PDFs and page PNGs produced by `mise`. Never edit by hand.                                   |
| `dissertation.toml`              | Read / Write   | Dissertation metadata (title, author, institution, supervisor, language).                             |
| `mise.toml`                      | Read / Write   | Project tool versions and build/check tasks.                                                          |

## Commands

Run project tasks from the repository root via `mise run`:

- `mise run build` — Compile `src/main.typ` to `out/dissertation.pdf`. Run after any change to templates, layout, or bibliography.
- `mise run watch` — Recompile automatically while editing.
- `mise run pages` — Render pages to PNG in `out/pages/`. Run and visually inspect the rendered images whenever changing typography, margins, tables, or figures.
- `mise run clean` — Clear generated files in `out/`.

## Research & Citation Integrity

- **Never fabricate or guess citations, authors, titles, publication years, DOIs, URLs, page numbers, quotes, or empirical findings.**
- Only add an entry to the bibliography if it comes from a real, verified primary source (e.g., a PDF, DOI, or bibliographic record stored or documented in `agents/`).
- If a claim in `src/chapters/` lacks evidence or a citation, flag it in your review (file + line + what needs verification) rather than inventing a reference.
- Never claim to have read a paper or dataset you did not inspect directly. State explicitly what was and was not verified.

## Reviewing `src/chapters/`

When asked to review or critique a chapter:

- Focus on argument structure, logical gaps, unsupported claims, unclear transitions, terminology drift, missing citations, and compliance with university/advisor requirements.
- Point out specific lines and explain _why_ something is weak rather than silently rewriting the author's voice.
- Flag clichés, filler, and overly generic phrasing—do not introduce them in your own suggestions.
- Write longer review reports to `agents/` (e.g., `agents/reviews/ch02-review.md`) so the author can work through them systematically.

## Layout & Typst Rules

- Keep all visual styling, headers/footers, margins, and typography rules inside `src/layout/` (never inside `src/chapters/`).
- Prefer native Typst mechanisms (bibliography `@key`, labels `<label>`, cross-references `@label`) over hardcoded numbers or manual formatting.
- Verify every layout change with `mise run build` and inspect `out/pages/` via `mise run pages` for overflows, orphan headings, broken tables, or awkward page breaks.

## Git Hygiene

- Never commit, push, reset, or rewrite Git history unless explicitly asked.
- Before finishing any task, verify with `git status` that nothing under `src/chapters/` was modified or created.
- Never commit generated files from `out/` (other than `out/.keep`).
