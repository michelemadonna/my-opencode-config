import type { Plugin } from "@opencode/plugin"
import { execFile } from "node:child_process"
import { promisify } from "node:util"

/**
 * code-review-graph plugin for OpenCode.
 *
 * Keeps the knowledge graph up-to-date and surfaces status
 * information automatically during coding sessions.
 *
 * Installed by: code-review-graph install --platform opencode
 */

const execFileAsync = promisify(execFile)

// Run code-review-graph quietly, swallowing errors. Never blocks the session.
async function runQuiet(args: string[], cwd: string, timeoutMs: number): Promise<string> {
  try {
    const { stdout } = await execFileAsync("code-review-graph", args, {
      cwd,
      timeout: timeoutMs,
    })
    return String(stdout ?? "").trim()
  } catch {
    return ""
  }
}

// One update at a time, per plugin instance. A second run started while one is
// going reads its in-progress marker as a crashed build and does a full rebuild.
// Edits that land during a run share a single follow-up run.
function makeUpdater(cwd: string): () => Promise<void> {
  let running = false
  let pending = false
  return async () => {
    if (running) {
      pending = true
      return
    }
    running = true
    try {
      do {
        pending = false
        await runQuiet(["update", "--skip-flows"], cwd, 60_000)
      } while (pending)
    } finally {
      running = false
    }
  }
}

export default {
  id: "code-review-graph",
  async setup(ctx) {
    const baseDir = ctx.location.directory
    const controller = new AbortController()
    const requestUpdate = makeUpdater(baseDir)

    // Show graph status when a new session starts.
    void (async () => {
      try {
        for await (const event of ctx.event.subscribe({ signal: controller.signal })) {
          if (event.type !== "session.created") continue
          // Only handle sessions for this plugin instance's location.
          const sessionDir = event.location?.directory
          if (sessionDir !== undefined && sessionDir !== baseDir) continue
          const output = await runQuiet(["status"], sessionDir ?? baseDir, 15_000)
          if (output) {
            console.log("[code-review-graph]", output)
          }
        }
      } catch {
        // Aborted on unload — ignore.
      }
    })()

    // Auto-update graph after file edits. V2 has no `file.edited` hook,
    // so trigger off successful edit/write/patch tool calls instead.
    await ctx.tool.hook("execute.after", async (event) => {
      if (event.status !== "completed") return
      const tool = String(event.tool ?? "").toLowerCase()
      if (tool !== "edit" && tool !== "write" && tool !== "patch") return
      void requestUpdate()
    })

    // Detect changes before git commit commands.
    await ctx.tool.hook("execute.before", async (event) => {
      const tool = String(event.tool ?? "").toLowerCase()
      if (tool !== "bash" && tool !== "shell" && tool !== "execute") return
      const input = (event.input ?? {}) as Record<string, unknown>
      const cmd = input.command ?? input.cmd ?? input.content ?? ""
      if (typeof cmd !== "string" || !/^git\s+commit/i.test(cmd)) return
      try {
        const output = await runQuiet(["detect-changes", "--brief"], baseDir, 30_000)
        if (output) {
          console.log("[code-review-graph] Pre-commit analysis:\n" + output)
        }
      } catch {
        // Swallow — never block a commit.
      }
    })

    return () => controller.abort()
  },
} satisfies Parameters<typeof Plugin.define>[0]
