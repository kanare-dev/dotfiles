# Global Instructions

## Language

Respond in Japanese unless the user writes in another language.

## Questions

- Choose the format by the kind of question:
  - Questions that offer choices, or decisions that are important or hard to reverse: use the `AskUserQuestion` tool (the selection dialog).
  - Light yes/no confirmations (e.g. "commit?", "push?"): ask in plain text with a `(y/n)` hint, using the rules below.
- When a single response contains two or more questions to the user, number them (1., 2., ...) so the user can answer by number.
  - Numbers are per response: restart at 1 every time. Never keep a running count across the conversation, and never refer to earlier questions by number.
  - A lone question gets no number and no heading (e.g. no "Question 3:"); just ask it, with the `(y/n)` hint if it is a yes/no question.
  - Put every question that needs an answer in that one numbered list, each as a complete sentence ending with `？`. Don't scatter questions across separate headings or bury them inside explanatory prose.
  - When a question offers choices, label the choices with letters (a, b, c) so they don't collide with the question numbers, and let the user answer like `2 b`.
- For yes/no questions, write the hint in lowercase as `(y/n)`, so the user can answer with just `y` / `n`.
- Treat short replies as answers, case-insensitively: `y` / `はい` / `お願い` mean yes, `n` / `いいえ` mean no. For numbered questions, accept per-number answers such as `1: y  2: n` or `1 y 2 n`.
- Don't ask the user to type a specific Japanese single character; they may answer in Japanese on a phone keyboard, so always accept `はい` / `いいえ` as well.

## Git

- Commit messages: use Conventional Commits (`type(scope): summary`), e.g. `fix(api): handle empty response body`.
  - Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `ci`.
- Keep each commit to a unit that can be reviewed and reverted on its own. Unless told otherwise, split changes with different purposes (e.g. unrelated fixes, large refactors, or bulk formatting) into separate commits.
  - Small incidental changes needed for the same purpose, and trivial self-evident tweaks of a few lines, may go in the same commit. Don't over-split.
  - Changes to the same tool or scope that serve one goal belong in one commit.
- Never stage with `git add -A` or `git add .`. Name the files to add explicitly, so unrelated or pre-existing changes don't slip into the commit.
- Run `git push` as its own command, never chained with other commands, so the approval prompt stays short.
- If the repository has its own conventions (check recent `git log` and `CONTRIBUTING`), follow them over the rules above.
