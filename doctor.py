
#!/usr/bin/env python3

import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ERRORS = []
WARNINGS = []


def ok(message):
    print(f"[OK]   {message}")


def warn(message):
    WARNINGS.append(message)
    print(f"[WARN] {message}")


def fail(message):
    ERRORS.append(message)
    print(f"[FAIL] {message}")


def section(title):
    print(f"\n=== {title} ===")


def load_json(path):
    try:
        with path.open(encoding="utf-8") as f:
            data = json.load(f)
        ok(path.name)
        return data
    except (OSError, ValueError) as exc:
        fail(f"{path.name}: {exc}")
        return {}


section("Runtime dependencies")

for name in (
    "opencode",
    "uvx",
    "serena",
    "mempalace-light-mcp",
    "rtk",
    "node",
    "git",
    "rg",
    "ssh",
):
    path = shutil.which(name)

    if path:
        ok(f"{name}: {path}")
    else:
        fail(f"{name}: not found in PATH")


section("Configuration files")

config = load_json(ROOT / "opencode.json")
slim = load_json(ROOT / "oh-my-opencode-slim.json")

if (ROOT / "AGENTS.md").is_file():
    ok("AGENTS.md")
else:
    fail("AGENTS.md missing")


section("Plugins")

plugins = config.get("plugins", [])

for name in ("oh-my-opencode-slim", "context-mode"):
    if name in plugins:
        ok(name)
    else:
        fail(f"{name}: not configured")

if "openrtk" in plugins:
    fail("Remove openrtk: official RTK plugin is preferred")

rtk_plugin = ROOT / "plugins" / "rtk.ts"

if rtk_plugin.is_file():
    ok(f"Official RTK plugin: {rtk_plugin}")
else:
    warn("Official RTK plugin not found")


section("Language Server Protocol")

if config.get("lsp") is True:
    ok("LSP enabled")
else:
    warn("LSP not explicitly enabled")


section("MCP servers")

mcp = config.get("mcp", {})
servers = mcp.get("servers", {})

expected = (
    "semble",
    "context-mode",
    "serena",
    "code-review-graph",
    "mempalace",
)

for name in expected:
    server = servers.get(name)

    if not isinstance(server, dict):
        fail(f"{name}: missing")
        continue

    if server.get("disabled", False):
        warn(f"{name}: disabled")
    else:
        ok(f"{name}: configured")

    if server.get("codemode") is True:
        ok(f"{name}: Code Mode enabled")
    else:
        warn(f"{name}: Code Mode not enabled")

    command = server.get("command", [])

    if command:
        executable = command[0]

        if shutil.which(executable):
            ok(f"{name}: executable available")
        else:
            fail(f"{name}: executable not found: {executable}")
    else:
        fail(f"{name}: command missing")

    for argument in command[1:]:
        if argument.startswith("/") and not Path(argument).exists():
            warn(f"{name}: path not found: {argument}")

for name in servers:
    if name not in expected:
        ok(f"Additional MCP server: {name}")

if "context-mode" in mcp:
    warn("Duplicate legacy Context Mode configuration")

semble = servers.get("semble", {})

if semble.get("protocol") == "2026-07-28":
    ok("Semble: expected MCP protocol")
else:
    warn("Semble: check MCP protocol compatibility")


section("Slim presets")

presets = slim.get("presets", {})
expected_presets = ("free", "economy", "code", "cybersec")

for name in expected_presets:
    if name in presets:
        ok(f"Preset: {name}")
    else:
        fail(f"Preset missing: {name}")

default = slim.get("preset")

if default in presets:
    ok(f"Default preset: {default}")
else:
    warn(f"Invalid or missing default preset: {default}")


section("Agent models")

for preset_name, preset in presets.items():
    print(f"\n--- {preset_name} ---")

    if not isinstance(preset, dict):
        fail(f"Invalid preset: {preset_name}")
        continue

    if "extends" in preset:
        parent = preset["extends"]

        if parent in presets:
            ok(f"Inherits: {parent}")
        else:
            fail(f"Unknown parent preset: {parent}")

    for agent_name, agent in preset.items():
        if not isinstance(agent, dict):
            continue

        model = agent.get("model")
        variant = agent.get("variant", "default")

        if model:
            models = model if isinstance(model, list) else [model]

            for item in models:
                ok(f"{agent_name}: {item} [{variant}]")

                if preset_name == "free":
                    if not (
                        isinstance(item, str)
                        and (
                            item.endswith(":free")
                            or item.endswith("-free")
                            or item == "openrouter/free"
                        )
                    ):
                        fail(
                            f"Free preset: unrecognized free model "
                            f"for {agent_name}: {item}"
                        )
        else:
            warn(f"{agent_name}: model inherited or unspecified")


section("Agent prompts")

prompt_dir = ROOT / "oh-my-opencode-slim"

common_agents = (
    "orchestrator",
    "explorer",
    "fixer",
    "oracle",
    "designer",
    "librarian",
    "deep-reasoner",
)

for agent in common_agents:
    path = prompt_dir / f"{agent}_append.md"

    if path.is_file():
        ok(path.name)
    else:
        warn(f"{path.name}: missing or defined inline")

cyber_dir = prompt_dir / "cybersec"

if cyber_dir.is_dir():
    for path in sorted(cyber_dir.glob("*.md")):
        ok(f"cybersec/{path.name}")
else:
    warn("Cybersec prompt directory missing")


section("MemPalace storage")

memory_root = Path.home() / ".local/share/mempalace"

for name in ("free", "engineering", "cybersec"):
    path = memory_root / name

    if path.is_dir():
        ok(f"{name}: {path}")
    else:
        warn(f"Memory directory missing: {path}")


section("Launcher")

if (ROOT / "launcher.zsh").is_file():
    ok("launcher.zsh")
else:
    warn("launcher.zsh missing")


section("Summary")

print(f"Errors:   {len(ERRORS)}")
print(f"Warnings: {len(WARNINGS)}")

if ERRORS:
    print("\nConfiguration check: FAILED")
    sys.exit(1)

if WARNINGS:
    print("\nConfiguration check: PASSED WITH WARNINGS")
else:
    print("\nConfiguration check: PASSED")

sys.exit(0)
