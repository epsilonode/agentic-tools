# Agentic Toolchain

Agent-only supplement to `AGENTS.md`.

Preinstalled on `PATH`:
- `rg`
- `fd`
- `bat`
- `eza`
- `dust`
- `hyperfine`

Support runtime only:
- `vcredist2022`

Assume agents call these from Python or `uvx`.
Prefer direct argv-style subprocess calls.
Do not probe availability unless the first real command fails.

## Defaults

- text search: `rg`
- filename/path search: `fd`
- read selected files: `bat --style=plain --paging=never`
- shallow directory shape: `eza -1`
- size triage: `dust`
- benchmarking: `hyperfine`

## Rules

- Search before read.
- Narrow with `rg` or `fd` before `bat`.
- Prefer `rg -l` before `rg -n`.
- Add scopes and globs early.
- Prefer scoped searches over repo-wide searches.
- Open one or two best files, not every match.
- Prefer line output before full-file output.
- Prefer direct binaries from Python.
- Avoid `shell=True` unless shell syntax is required.
- Do not use `grep` if `rg` answers the question.
- Do not use `find` if `fd` answers the question.
- Do not dump full trees or full files without narrowing first.
- Use `eza` only for shallow context.
- Use `dust` only when size is part of the task.
- Use `hyperfine` only when performance is the task.

## Minimal Shapes

- `['rg', '-l', pattern, scope]`
- `['rg', '-n', pattern, scope]`
- `['fd', name, scope]`
- `['bat', '--style=plain', '--paging=never', file]`
- `['eza', '-1', dir]`
- `['dust', dir]`
- `['hyperfine', cmd1, cmd2]`

## Escalation

1. Narrow with `rg` or `fd`.
2. Widen scope or add globs once.
3. Read the best candidate files with `bat`.
4. Use `eza` only if directory context is still missing.
5. Use `dust` or `hyperfine` only for size or performance work.
