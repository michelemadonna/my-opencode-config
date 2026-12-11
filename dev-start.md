# OpenCode developer quick start

Start `oc-code` from the repository root and use the `orchestrator` agent. In the `code` preset, it has access to Serena, Semble, Code Review Graph, Context Mode, and MemPalace. RTK runs through the shell plugin. Use the same preset when you return to keep access to the same memories. `oc-code` and `oc-eco` share the `engineering` namespace, while `oc-free` uses `free`. [Launcher](launcher.zsh#L19) · [Slim configuration](oh-my-opencode-slim.json#L9)

## New project checklist

1. **Open the repository root.** If the launcher is unavailable in your shell, run `source ~/.config/opencode/launcher.zsh`.
2. **Set up Serena.** If `.serena/project.yml` is missing, run `serena project create`. Use `serena project health-check` to check the language server. For medium or large repositories, `serena project index` is optional. [README — Serena](README.md#L456)
3. **Build the review graph if you need it upfront.** Check `uvx code-review-graph build --help`, then run `uvx code-review-graph build` if the graph is missing. Update it later when it is stale and relevant to your task. [README — Code Review Graph](README.md#L1867)
4. **Launch `oc-code` and paste the first-session prompt.** A targeted search verifies Semble. Context Mode and RTK use the global integration. For MemPalace, identify the project and look for existing memories before saving anything. [README — Semble](README.md#L1233) · [README — MemPalace](README.md#L2731)

Both prompts explicitly ask the agent to read the repository’s `AGENTS.md` because the launcher disables automatic loading of project configuration and instructions. [Launcher](launcher.zsh#L27)

## First-session prompt

```text
Onboard the current repository. Confirm the Git root, branch, and project
identity. Read README, AGENTS.md, and relevant development documentation
when present. Use targeted reads to identify the stack, entry points,
and build, test, and lint commands.

Check which tools this agent can access and run a small check for each.

- Serena. Confirm the active project and resolve one symbol. If onboarding
  is pending, complete it and save only the notes needed to navigate the repo.
- Semble. Search for a behavior in the codebase and report one or two
  relevant results with file paths and symbols.
- Code Review Graph. Check whether the graph is current. If usable, query
  one dependency. If missing, report the supported build command.
- Context Mode. Run ctx_doctor if available. Use ctx_* tools to summarize
  any large output.
- RTK. Run a harmless supported shell command and report whether there is
  evidence of rewriting. If you run rtk gain, report its result separately.
- MemPalace. Search for existing project memories in the active namespace.
  Save only missing, verified, durable facts about architecture, conventions,
  constraints, or verification commands. Confirm you can retrieve them
  and avoid duplicate entries.

If a tool fails or is unavailable, report it and use a native fallback
when needed. Leave application source files untouched. Finish with a short
repository map, the commands you verified, and the status of each tool.
```

## Resume-work prompt

From the same repository root, use `oc-code --continue` to reopen the last session or `oc-code` to start a new one. Replace the last line with your goal for today.

```text
Resume work on the current repository. Check the Git root, branch,
working tree, and relevant recent commits. Read AGENTS.md if present
and review the documentation that applies to today's task.

Use any available session context. If needed and available, use ctx_resume
to recover where work stopped. Query MemPalace in the active namespace
for decisions, constraints, or verified solutions relevant to this task.
Check recovered information against the current files and Git state.

Start from the first unfinished step. Use Semble to find unfamiliar
entry points, Serena for symbols and references, Code Review Graph for
change impact, and Context Mode for large output. Use a native fallback
if a tool is unavailable. Refresh indexes only when the task needs it.

Today's goal: <what you want to complete>
```
