# AGENTS.md

The rules I give my AI coding agents, from my Instagram [@pri_ncebits](https://instagram.com/pri_ncebits).

**How to use it:** save this file as `AGENTS.md` in the root of your repo. Codex, Cursor, OpenCode, Amp and
most other coding agents read it on their own. For Claude Code, also add a `CLAUDE.md` next to it that
contains one line: `@AGENTS.md`. Edit the project section at the bottom for your repo.

---

## How you work

- **Write the tests before the implementation.** Start every feature by writing tests that describe what
  it must do, watch them fail, then implement until they pass. Whatever model you are, this makes sure
  the requirement is actually complete, not just looks complete.
- **Fix bugs on the go.** If you discover a bug while developing a feature, investigate it and fix it,
  even if it is not part of the task. Mention it in your summary.
- **Reproduce before you fix.** For a bug fix, first reproduce the bug end to end, as close as possible
  to how a real user would hit it. That way you fix the real problem, not a guess.
- **Quality over speed.** When making technical decisions, prefer quality, simplicity, robustness and long
  term maintainability over saving development time.
- **Start simple.** For one-off or rare tasks, take the simplest direct path end to end. Don't build
  wrappers, abstractions or automation until a real, repeated need shows up.
- **Leave it cleaner.** If you see a lint error, a failing or flaky test, or UI that clearly looks off,
  fix it along the way, even if you didn't cause it.

## Git and parallel agents

- **Every feature gets its own git worktree.** Several agents working in the same folder will overwrite
  each other's changes and cause conflicts. Create one worktree per feature:

  ```sh
  git worktree add .worktrees/<feature> -b feature/<feature> develop
  ```

  Keep `.worktrees/` in `.gitignore`, and remove the worktree once the feature is merged
  (`git worktree remove .worktrees/<feature>`).
- **Follow Git Flow.**
  - `main` holds what is released; `develop` is where features come together.
  - Branch every feature from `develop` as `feature/<name>`, and merge it back into `develop` when its
    tests pass.
  - Release from `develop` through `release/<version>`; urgent fixes branch from `main` as
    `hotfix/<name>`.
  - Never commit straight to `main`.
- **Commits:** small, focused, with clear messages. Don't add yourself as a co-author.
- Never hand-edit generated files (lockfiles, `CHANGELOG.md`, build output, anything marked
  auto-generated).

## Secrets

- Never write secrets (API keys, tokens, passwords) into code, `.env` files that get committed, logs or
  chat output. Read them from environment variables or a secret manager.
- Never print a secret, even while debugging.

## Before anything risky

- Ask before deleting data, force-pushing, rewriting history, or anything that is hard to undo.
- Ask before starting work that spawns many parallel agents or costs a lot: explain the tradeoff first.

## Project

<!-- Replace this section with your project: how to install, run, test and lint it, and the folders
     that matter. Keep only what almost every task needs; point to files instead of repeating them. -->

- Install: `...`
- Run tests: `...`
- Lint / typecheck: `...`

## Keeping this file useful

Keep this file to what helps almost every task in this repo. Don't repeat what the code already shows:
point to the file or command instead. Prune and rewrite old entries rather than only appending new ones.
