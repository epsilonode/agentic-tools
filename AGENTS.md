# Workspace Rules

## Process Management

- Use `pm2` for long-running processes.
- Use `pm2` for server instances.
- Use `pm2` for processes that may fail, hang, or otherwise need restartable supervision.

## Browser Validation

- Validate browser-based workflows and tests using Playwright.

## Search Rules

- Use Morph MCP for any large grep operation.
- Use Morph MCP for codebase searches that span more than one file, if available.
- Prefer Morph MCP when investigating, searching, or finding information in online Git repositories.

## Agent Rules

- Do not create agent-specific instruction files.
- Use the shared root `AGENTS.md` file for agent rules and onboarding instructions.
- Reference `agentic-toolchain.md` for project toolchain conventions and higher-level environment guidance.
- When delegating to agents, pass only the task-specific context they need and reference `AGENTS.md` instead of repeating global rules.
- Use a shared agentic todo list in `todo.sexp` for ongoing work so tasks can be resumed across sessions and agents.
- The shared `todo.sexp` should always include a short, token-efficient onboarding/resume section represented as a todo item.
- Keep the onboarding/resume todo focused on current state, active processes, blockers, and the next best action.

## Toolchain Rules

- Prefer `mise.toml` for high-level tool and language dependencies such as Node, Python, Bun, `uv`, and Pixi.
- Prefer `pixi.toml` for runtime dependencies that ship with the project when they come from the Conda ecosystem.
- Prefer `pyproject.toml` together with `uv` and `uvx` for the evolving agentic harness and Python-specific project tooling.
- Prefer Chocolatey (`choco`) for Windows runtime dependencies needed in support of other installs, such as `vcredist`.

## Python Tooling

- Prefer Python over PowerShell for scripting and automation when practical.
- Maintain a project Python environment definition via `pyproject.toml`, aligned with the repo toolchain files when present.
- Always check the repo tool-stack definition file first and prefer the latest stack declared there before introducing or invoking Python tooling.
- Use Astral `uv` to create, install, update, and run the project Python tool stack.
- On first Python-oriented run, install or update the `uv` stack if needed before invoking project Python tools.
- Use `uv` for Python tool calls and invocations whenever practical.
- When an invocation, tool call, or code path fails due to missing capabilities, consider installing packages tailored to the project use case.
- Continuously evolve the project-specific Python stack through `uv` as project needs become clearer.

## Patch Rules

- Small, simple patches may use standard editing methods.
- Patches applied to empty files may use standard editing methods.
- Use Morph MCP for large or complicated patches, if available.
- Use Morph MCP when patching large files or multiple files, if available.
- If a patch attempt fails, use Morph MCP for the next patch attempt, if available.
