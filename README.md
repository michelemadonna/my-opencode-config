# OpenCode Slim stack V5

One shared OpenCode configuration, one Slim JSON with four native presets, shared Markdown prompts and profile-specific overrides. Model assignments are preserved from the previous archive. Cybersec is local defensive engineering only. Custom agent prompts are inline as well as retained in Markdown for reference; verify whether your Slim release also appends custom-agent files (avoid duplicate instructions).

## Install
Run `bash install.sh` on macOS. Existing managed files are moved into a timestamp-independent unique backup directory; existing plugins and credentials are untouched. Remove sourcing of the old launcher and source `~/.config/opencode/launcher.zsh` instead. Existing tools and exact Context Mode paths are retained. RTK uses only the official local plugin.

## Usage
Use `oc-free`, `oc-eco`, `oc-code`, `oc-sec`. `oc` defaults to Free unless `OC_DISCOUNT_CONFIRMED=1` and the inherited Rome-time schedule matches; the discount schedule is not verified. Always use the launcher, including for diagnostics: it sets the memory namespace and title model environment variables, switches native OpenRouter credentials, and selects the Slim preset. Do not switch presets inside a session or run different accounts concurrently. Native credentials are shared. Free uses public/non-sensitive code only. No paid web search fallback is configured. Keep provider guardrails and rotate exposed keys.

## Validation
Run `python3 ~/.config/opencode/doctor.py`; then sequentially run `oc-free mcp list`, `oc-eco mcp list`, `oc-code mcp list`, `oc-sec mcp list`. Inspect effective configuration, title model interpolation, actual agent list (security roles only in Cybersec), custom prompt loading, reasoning variants, MCP allowlists and memory isolation. Check RTK gain and Context Mode doctor. The shared config requires launcher environment variables; direct Desktop launch is not configured by this package. The upstream schema and runtime behavior have not been independently verified in this environment. If preset-specific custom agents are unsupported, stop and adapt to the installed Slim schema rather than silently exposing them in other profiles. Prompt instructions are not security boundaries. No credentials included.

# OpenCode Slim stack V5

One shared OpenCode configuration, one Slim JSON with four native presets, shared Markdown prompts and profile-specific overrides. Model assignments are preserved from the previous archive. Cybersec is local defensive engineering only. Custom agent prompts are inline as well as retained in Markdown for reference; verify whether your Slim release also appends custom-agent files (avoid duplicate instructions).

## Install
Run `bash install.sh` on macOS. Existing managed files are moved into a timestamp-independent unique backup directory; existing plugins and credentials are untouched. Remove sourcing of the old launcher and source `~/.config/opencode/launcher.zsh` instead. Existing tools and exact Context Mode paths are retained. RTK uses only the official local plugin.

## Usage
Use `oc-free`, `oc-eco`, `oc-code`, `oc-sec`. `oc` defaults to Free unless `OC_DISCOUNT_CONFIRMED=1` and the inherited Rome-time schedule matches; the discount schedule is not verified. Always use the launcher, including for diagnostics: it sets the memory namespace and title model environment variables, switches native OpenRouter credentials, and selects the Slim preset. Do not switch presets inside a session or run different accounts concurrently. Native credentials are shared. Free uses public/non-sensitive code only. No paid web search fallback is configured. Keep provider guardrails and rotate exposed keys.

## Validation
Run `python3 ~/.config/opencode/doctor.py`; then sequentially run `oc-free mcp list`, `oc-eco mcp list`, `oc-code mcp list`, `oc-sec mcp list`. Inspect effective configuration, title model interpolation, actual agent list (security roles only in Cybersec), custom prompt loading, reasoning variants, MCP allowlists and memory isolation. Check RTK gain and Context Mode doctor. The shared config requires launcher environment variables; direct Desktop launch is not configured by this package. The upstream schema and runtime behavior have not been independently verified in this environment. If preset-specific custom agents are unsupported, stop and adapt to the installed Slim schema rather than silently exposing them in other profiles. Prompt instructions are not security boundaries. No credentials included.

## V7 changes
Added Reverse Engineer and Exploit Analyst to Cybersec for local analysis and regression testing. The existing five MCP servers and launcher are unchanged. Kali MCP is not connected: a restricted diagnostic interface must be identified before integration. For manual router inventory in your own lab, use Nmap directly.


## Tools

### **Context Mode: Practical Guide for OpenCode**

#### **1. Overview**

Context Mode is designed to reduce token consumption by preventing large tool outputs from being loaded directly into the model's context window.

Within our OpenCode and Oh My OpenCode Slim stack, each tool has a specific responsibility.

| Tool              | Responsibility                        |
| ----------------- | ------------------------------------- |
| Context Mode      | Context and large-output management   |
| Serena            | Semantic code navigation and editing  |
| Semble            | Semantic repository search            |
| Code Review Graph | Dependency analysis and change impact |
| RTK               | Shell output compression              |
| Code Mode         | Efficient MCP tool composition        |
| MemPalace Light   | Persistent memory across sessions     |

These tools should complement each other rather than perform redundant operations.

#### **2. Initializing a New Project**

Unlike source code indexing tools, Context Mode does not normally require manual initialization for each new project.

Since Context Mode is already configured globally as an OpenCode plugin and MCP server, it should become available automatically when OpenCode is launched from the project directory.

```
cd ~/Projects/my-project
oc-code
```

There is no need to duplicate the MCP configuration inside each repository.

Context Mode automatically manages its knowledge base, allowing indexed information to be retrieved without repeatedly loading large outputs into the conversation.

##### **Recommended first-session workflow**

1. Open the project root.
2. Launch OpenCode using the appropriate preset.
3. Optionally request an initial project analysis.
4. Verify Context Mode availability.
5. Start working normally.

Full repository indexing is not required.

#### **3. Commands and Diagnostics**

The following operations can be requested directly from the OpenCode conversation.

| Prompt        | Purpose                  | When to use                     |
| ------------- | ------------------------ | ------------------------------- |
| `ctx stats`   | Display usage statistics | After substantial work          |
| `ctx doctor`  | Diagnose the integration | Installation or troubleshooting |
| `ctx upgrade` | Upgrade the integration  | When updating                   |
| `ctx purge`   | Clear the knowledge base | Intentional reset               |

Since `/ctx-stats` was not recognized as a slash command in our OpenCode installation, use an explicit natural-language prompt instead.

```
Call the ctx_stats tool and display its full output.
```

To verify the integration:

```
Call the ctx_doctor tool and report any configuration,
integration or runtime issues.
```

**Do not run&#x20;**`ctx purge`**&#x20;at the beginning of every session.** It is intended for intentional knowledge base resets.

#### **4. Available MCP Tools**

The following table describes the main Context Mode tools. Availability may vary depending on the installed version.

| Tool                  | Purpose                                                   |
| --------------------- | --------------------------------------------------------- |
| `ctx_execute`         | Execute code and return only relevant results             |
| `ctx_execute_file`    | Process large files without loading their entire contents |
| `ctx_batch_execute`   | Batch related operations and index their results          |
| `ctx_fetch_and_index` | Retrieve and index web documentation                      |
| `ctx_index`           | Explicitly index content                                  |
| `ctx_search`          | Search previously indexed information                     |
| `ctx_resume`          | Recover previous session context, where supported         |
| `ctx_stats`           | Display usage and context efficiency statistics           |
| `ctx_doctor`          | Diagnose installation and integration issues              |
| `ctx_upgrade`         | Upgrade Context Mode                                      |
| `ctx_purge`           | Clear indexed information                                 |

##### **Tool selection strategy**

| Operation                          | Preferred tool        |
| ---------------------------------- | --------------------- |
| Small file read                    | Native tools          |
| Exact identifier search            | Ripgrep               |
| Unknown code location              | Semble                |
| Symbol navigation                  | Serena                |
| Dependency analysis                | Code Review Graph     |
| Standard shell command             | RTK                   |
| Large build output                 | Context Mode          |
| Large test output                  | Context Mode          |
| Structured data processing         | Context Mode          |
| Previously indexed information     | `ctx_search`          |
| External documentation             | `ctx_fetch_and_index` |
| Persistent architectural knowledge | MemPalace             |

#### **5. Recommended Prompts**

These prompts can be used directly within OpenCode. They are compatible with the general objectives of our multi-agent harness.

**Initialize a new project**

Inspect the project structure, architecture, dependencies, build system and testing conventions. Use Context Mode for large outputs and return only a concise project overview. Avoid unnecessary indexing and redundant tool calls. Do not modify files.

**Resume an existing project**

Recover relevant previous session context using Context Mode. Identify pending tasks, recent decisions, unresolved errors and constraints. Consult MemPalace only for durable project knowledge. Avoid repeating previous investigations.

**Analyze build errors**

Run the project build using Context Mode for output management. Return only actionable errors, affected files and relevant diagnostics. Avoid returning the complete build log.

**Analyze test results**

Run the test suite using Context Mode. Report test totals, failures, relevant stack traces and probable root causes. Keep verbose output indexed instead of loading it into the conversation.

**Analyze large log files**

Analyze the relevant log files using Context Mode. Group recurring errors, identify significant events and extract only the information required to diagnose the problem. Do not load complete log files into the conversation.

**Research external documentation**

Retrieve and index the relevant official documentation using Context Mode. Search the indexed content for the information required by the current task. Avoid repeatedly fetching the same documentation.

**Measure context efficiency**

Call ctx_stats and display the complete statistics. Explain the amount of raw output processed, context reduction and estimated token savings. Do not invent missing metrics.

**Verify tool integration**

Verify that Context Mode is available and operational. Call ctx_doctor and ctx_stats. Report configuration issues, available tools and any evidence that Context Mode is being used correctly.

#### **6. Global AGENTS.md Integration**

The following instructions can be appended to:

```
~/.config/opencode/AGENTS.md
```

Do not replace the existing global instructions, since they also coordinate the other tools and agents in our harness.

```
## Context Mode and Output Management

Use Context Mode to minimize context consumption without sacrificing correctness.

### Tool Selection

- Prefer native tools for small, targeted operations.
- Use RTK for ordinary shell output compression.
- Use Context Mode for large logs, build output, test results, documentation and structured data.
- Use `ctx_execute` for computation, filtering and aggregation.
- Use `ctx_execute_file` for processing large files.
- Use `ctx_batch_execute`, when available, for related independent operations.
- Use `ctx_search` to retrieve previously indexed information.
- Use `ctx_fetch_and_index` for substantial external documentation.
- Use native editing tools for source code modifications.

### Context Management

- Return only relevant findings instead of raw output.
- Avoid loading large files directly into the conversation.
- Prefer indexed documentation over repeated fetching.
- Reuse previously retrieved information.
- Avoid indexing entire repositories without a concrete need.
- Recover relevant previous session context before repeating investigations.
- Preserve sufficient diagnostic information to verify conclusions.
- Expand retrieved context only when necessary.

### Memory Management

- Use Context Mode for working context and indexed operational information.
- Use MemPalace for durable project knowledge, architectural decisions, conventions and reusable lessons.
- Avoid duplicating information across memory systems.
- Never index credentials, tokens, private keys or unnecessary sensitive data.
- Do not purge existing knowledge without explicit user authorization.

### Efficiency and Verification

- Do not introduce redundant tool calls solely to enforce tool usage.
- Avoid unnecessary intermediate summaries.
- Prefer deterministic filtering and aggregation over model-based processing of large outputs.
- Use `ctx_stats` when explicitly requested to evaluate context efficiency.
- Use `ctx_doctor` when diagnosing Context Mode integration issues.
- Treat indexed information as potentially stale and verify critical findings against current source files.
- Never sacrifice correctness solely to reduce token consumption.
```
These instructions are customized for our harness rather than copied from the official Context Mode configuration.

#### **7. Integration with the Other Tools**

The orchestrator and specialist agents should select the most appropriate tool for each operation.

**OpenCode + Oh My OpenCode Slim**

Orchestrator and specialist agents

Unknown code location -> Semble

Symbol navigation and references -> Serena

Dependencies and change impact -> Code Review Graph

Exact textual search -> Ripgrep

Standard shell output -> RTK

Large outputs and data processing -> Context Mode

Previously indexed information -> Context Mode

MCP tool composition -> Code Mode

Persistent project knowledge -> MemPalace Light

Simple source code modifications -> Native tools

##### **Context Mode vs. RTK**

| Feature                        | RTK     | Context Mode            |
| ------------------------------ | ------- | ----------------------- |
| Shell output compression       | Yes     | Yes, through processing |
| Structured data processing     | Limited | Yes                     |
| Knowledge indexing             | No      | Yes                     |
| Search previous outputs        | No      | Yes                     |
| Automatic shell integration    | Yes     | Depends on integration  |
| Persistent indexed information | No      | Yes                     |
| Large documentation processing | Limited | Yes                     |

RTK should handle ordinary shell output compression, while Context Mode should handle operations requiring more substantial filtering, computation, indexing or retrieval.

##### **Context Mode vs. MemPalace**

| Feature                     | Context Mode    | MemPalace               |
| --------------------------- | --------------- | ----------------------- |
| Working context             | Primary purpose | Secondary               |
| Large tool outputs          | Yes             | Not intended            |
| Build and test results      | Yes             | Not intended            |
| Documentation indexing      | Yes             | Not its primary purpose |
| Architectural decisions     | Possible        | Preferred               |
| Coding conventions          | Possible        | Preferred               |
| Lessons learned             | Possible        | Preferred               |
| Long-term project knowledge | Secondary       | Primary purpose         |

Context Mode manages operational information. MemPalace manages durable knowledge.

#### **8. Data Storage**

The documented Context Mode storage architecture uses a project-specific SQLite database.

```
~/.context-mode/
└── projects/
    └── <projectKey>/
        └── context.db
```

Check the total disk usage:

```
du -sh ~/.context-mode
```

Locate existing databases:

```
find ~/.context-mode -name '*.db'
```

Inspect their sizes:

```
find ~/.context-mode -name '*.db' -exec du -h {} \;
```

These databases are local operational data and should not be committed to Git.

The exact storage layout may vary depending on the installed Context Mode version.

#### **9. Recommended Daily Workflow**

| Stage                  | Action                                     | Required              |
| ---------------------- | ------------------------------------------ | --------------------- |
| New project            | Launch OpenCode from the project root      | Yes                   |
| First session          | Request an initial project overview        | Optional              |
| First session          | Run `ctx_doctor`                           | Optional              |
| Existing project       | Recover relevant previous context          | When needed           |
| Development            | Automatic Context Mode usage               | Automatic             |
| Build and testing      | Process large outputs through Context Mode | When appropriate      |
| Documentation research | Fetch, index and search documentation      | When appropriate      |
| Long sessions          | Retrieve previously indexed information    | When needed           |
| End of session         | Review `ctx_stats`                         | Optional              |
| After updates          | Run `ctx_doctor`                           | Recommended           |
| Knowledge base reset   | Run `ctx_purge`                            | Only when intentional |

#### **10. Measuring Effectiveness**

Context Mode should be evaluated using actual usage statistics rather than simply checking whether the MCP server is connected.

Relevant metrics include:

- Raw output processed.
- Output returned to the model.
- Context reduction percentage.
- Estimated token savings.
- Indexed content size.
- Tool invocation frequency.
- Reuse of previously indexed information.

#### **11. Best Practices**

| Recommended                                   | Avoid                                   |
| --------------------------------------------- | --------------------------------------- |
| Automatic integration                         | Manual initialization for every project |
| Targeted indexing                             | Unnecessary full repository indexing    |
| Reusing indexed results                       | Repeating identical tool calls          |
| Filtering large outputs                       | Loading complete logs                   |
| Combining complementary tools                 | Calling every available MCP             |
| Measuring actual efficiency                   | Assuming every tool call saves tokens   |
| Maintaining persistent knowledge in MemPalace | Duplicating memory across systems       |
| Verifying critical findings                   | Blindly trusting indexed information    |

#### **12. Quick Reference**

**Start a new project**

```
cd ~/Projects/my-project
oc-code
```

**Check integration**

`Call ctx_doctor and report any issues.`

**Check statistics**

`Call ctx_stats and display its full output.`

**Recover context**

`Recover relevant previous session context before continuing.`

**Check storage**

```
du -sh ~/.context-mode
find ~/.context-mode -name '*.db'
```

## **13. Official Resources**

- [Context Mode GitHub Repository](https://github.com/mksglu/context-mode?utm_source=chatgpt.com)
- [Context Mode Releases](https://github.com/mksglu/context-mode/releases?utm_source=chatgpt.com)
- [Context Mode Issues](https://github.com/mksglu/context-mode/issues?utm_source=chatgpt.com)

**Version compatibility note:** This guide assumes our existing global OpenCode plugin and MCP configuration. The exact tool names, storage paths, session recovery capabilities and automatic hooks should be confirmed against the installed Context Mode version using `ctx_doctor`. The recommended prompts and `AGENTS.md` instructions are customized for our harness and are not official upstream defaults.


### **Serena: Practical Guide for OpenCode**

#### **1. Overview**

Serena is a semantic code intelligence toolkit that provides AI coding agents with language-aware navigation, symbol discovery, reference analysis and targeted source code editing.

Unlike conventional filesystem tools, Serena understands code through Language Server Protocol (LSP) integrations, allowing agents to work with classes, methods, functions and other symbols rather than repeatedly reading entire files.

Within our OpenCode and Oh My OpenCode Slim stack, Serena is primarily responsible for **semantic code navigation and targeted editing**.

| Tool              | Responsibility                                     |
| ----------------- | -------------------------------------------------- |
| Serena            | Symbol navigation, references and semantic editing |
| Semble            | Semantic repository search                         |
| Code Review Graph | Dependency analysis and change impact              |
| Context Mode      | Context and large-output management                |
| RTK               | Shell output compression                           |
| Code Mode         | Efficient MCP tool composition                     |
| MemPalace Light   | Persistent memory across sessions                  |
| Ripgrep           | Exact textual search                               |

Serena is particularly useful for large Java, Spring Boot, Python, Rust and TypeScript projects, where understanding relationships between symbols is more efficient than repeatedly reading complete source files.

#### **2. Global OpenCode Configuration**

Our existing Serena MCP configuration uses the `ide` context and automatically selects the project based on the current working directory.

```
"serena": {
  "type": "local",
  "command": [
    "serena",
    "start-mcp-server",
    "--context",
    "ide",
    "--project-from-cwd"
  ],
  "codemode": true,
  "disabled": false,
  "timeout": 60000
}
```

This configuration belongs in the `mcp.servers` section of our global OpenCode configuration.

```
~/.config/opencode/opencode.json
```

There is no need to configure Serena separately as an MCP server for each repository.

We use `ide` because the installed Serena version did not provide a dedicated `opencode` context.

#### **3. Initializing a New Project**

Unlike Context Mode, Serena benefits from project-specific configuration, optional indexing and initial onboarding.

These are three distinct operations.

| Operation          | Purpose                        | Frequency            |
| ------------------ | ------------------------------ | -------------------- |
| Project creation   | Generate project configuration | Once                 |
| Indexing           | Pre-cache symbol information   | Initially, if needed |
| Activation         | Select the working project     | Each session         |
| Onboarding         | Generate project knowledge     | Initially            |
| Memory maintenance | Update project knowledge       | When necessary       |

Serena can create projects implicitly during activation or explicitly through its CLI.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



### **Step 1: Enter the project directory**

```
cd ~/Projects/my-project
```

### **Step 2: Create the Serena project**

```
serena project create
```

Serena detects the programming languages used in the repository.

For an empty Java project:

```
serena project create --language java
```

For a Python project:

```
serena project create --language python
```

For a multilingual project:

```
serena project create \
  --language python \
  --language typescript
```

### **Step 3: Index the project**

For medium-sized and large repositories:

```
serena project index
```

Alternatively, combine creation and indexing:

```
serena project create --index
```

Indexing is optional. It reduces initial symbol retrieval latency by preparing cached information in advance.

Serena automatically maintains its index during normal usage, so repeated full indexing should not be necessary.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



### **Step 4: Verify project health**

```
serena project health-check
```

This is particularly useful when setting up a new programming language or troubleshooting a language server.

### **Step 5: Launch OpenCode**

```
oc-code
```

With `--project-from-cwd`, Serena should automatically select the current project.

### **Step 6: Perform onboarding**

Inside OpenCode, use the following prompt:

```
Check whether Serena onboarding has already been completed
for the current project.

If not, perform onboarding and save the essential project
knowledge using Serena's memory tools.

Keep memories concise and avoid unnecessary repository-wide
file reads. Do not modify application source code.
```

Onboarding is normally initiated automatically for a project without existing memories. Explicitly requesting it is useful when the agent fails to complete the process.

Review the generated memories before starting substantial development work.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub



## **4. Project Directory Structure**

A Serena-enabled repository typically contains the following structure:

**my-project/**

**.serena/**

project.yml

Project configuration

project.local.yml

Optional local overrides

.gitignore

Local exclusion rules

**memories/**

Project-specific knowledge

project_overview\.md

coding_conventions.md

suggested_commands.md

architecture.md

**cache/**

Local cached information, where applicable

**src/**

README.md

AGENTS.md

The memory filenames shown above are illustrative. Serena does not necessarily generate exactly these files.

### **What should be committed to Git?**

| File or directory           | Commit?                                             |
| --------------------------- | --------------------------------------------------- |
| `.serena/project.yml`       | Yes                                                 |
| `.serena/.gitignore`        | Yes                                                 |
| `.serena/memories/`         | Optional, recommended for reviewed shared knowledge |
| `.serena/cache/`            | No                                                  |
| `.serena/project.local.yml` | No                                                  |
| Global Serena configuration | No                                                  |

Project memories should be reviewed before committing them, particularly to ensure that they contain no credentials, sensitive information or machine-specific paths.

## **5. CLI Commands and Diagnostics**

These commands are executed directly in the terminal, outside OpenCode.

| Command                                | Purpose                                   |
| -------------------------------------- | ----------------------------------------- |
| `serena --help`                        | Display available commands                |
| `serena project create`                | Create project configuration              |
| `serena project create --index`        | Create and index a project                |
| `serena project index`                 | Prepare the symbol cache                  |
| `serena project health-check`          | Verify project and language server health |
| `serena config edit`                   | Edit global configuration                 |
| `serena context list`                  | List available contexts                   |
| `serena mode list`                     | List available modes                      |
| `serena tools list --all`              | List supported tools                      |
| `serena tools description find_symbol` | Display a tool description                |
| `serena prompts list`                  | List internal prompt definitions          |
| `serena memories --help`               | Display memory management commands        |
| `serena memories check`                | Check memory reference integrity          |

These commands are documented by Serena upstream, although availability may vary with the installed release.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



### **Verify the installed version**

Since Serena was installed using `uv`, you can inspect the installed tool environment with:

```
uv tool list
```

To update Serena:

```
uv tool upgrade serena
```

Use the actual installed package name reported by `uv tool list` if it differs.

## **6. Available MCP Tools**

Serena provides tools for symbolic navigation, source editing, project management and memory operations.

Recent versions may also expose namespaced interfaces such as `lsp`, `ide`, `edit` and `mem`. The following table uses the familiar individual tool names; check the actual tool list exposed by your installation.

### **Semantic code navigation**

| Tool                       | Purpose                                              |
| -------------------------- | ---------------------------------------------------- |
| `get_symbols_overview`     | Inspect symbols defined in a file                    |
| `find_symbol`              | Locate classes, functions, methods and other symbols |
| `find_referencing_symbols` | Identify references to a symbol                      |
| `find_implementations`     | Locate implementations, where supported              |
| `get_type_hierarchy`       | Inspect inheritance relationships, where supported   |
| `search_for_pattern`       | Search source files using patterns                   |

### **Semantic editing**

| Tool                   | Purpose                                                |
| ---------------------- | ------------------------------------------------------ |
| `replace_symbol_body`  | Replace a symbol's implementation                      |
| `insert_after_symbol`  | Insert code after a symbol                             |
| `insert_before_symbol` | Insert code before a symbol                            |
| `rename_symbol`        | Rename a symbol and update references, where supported |
| `replace_content`      | Perform targeted content replacement                   |

### **Project and memory management**

| Tool                         | Purpose                                  |
| ---------------------------- | ---------------------------------------- |
| `get_current_config`         | Inspect active project and configuration |
| `activate_project`           | Select a project, when enabled           |
| `check_onboarding_performed` | Check onboarding status, where exposed   |
| `onboarding`                 | Retrieve onboarding instructions         |
| `list_memories`              | List available memories                  |
| `read_memory`                | Retrieve stored project knowledge        |
| `write_memory`               | Store project knowledge                  |
| `edit_memory`                | Update existing knowledge                |
| `delete_memory`              | Remove obsolete knowledge                |

The exact exposed toolset depends on Serena's release, active context, modes and language backend.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://oraios.github.io\&sz=32)

Serena Documentation



## **7. Recommended Prompts**

The following prompts are designed for our OpenCode multi-agent harness.

**Initialize a new project**

Verify that Serena is operating on the current project. Check whether onboarding has been completed. If necessary, perform onboarding and create concise memories covering architecture, build commands, testing conventions and important project constraints. Do not modify source code.

**Resume an existing project**

Verify the active Serena project and inspect available project memories. Read only the memories relevant to the current task. Do not repeat onboarding or rebuild the index unnecessarily.

**Understand a codebase**

Use Serena to inspect the relevant symbols, interfaces and relationships. Use Semble only when the relevant implementation location is unknown. Return a concise architectural explanation without reading unrelated files.

**Trace a method or function**


Locate the specified symbol using Serena. Inspect its implementation, signature, callers and relevant dependencies. Retrieve only the source fragments required to explain its behavior.

**Perform a targeted refactoring**

Use Serena to locate the affected symbols and references. Use Code Review Graph when broader dependency analysis is justified. Perform the smallest correct semantic modification, preserve existing behavior and run the relevant tests.

**Analyze an inheritance hierarchy**

Use Serena's symbolic navigation capabilities to identify the relevant interfaces, parent classes, implementations and overridden methods. Verify important relationships against the current source code.

**Update project memories**

Review existing Serena project memories. Update only information that is obsolete or materially incomplete. Preserve verified build commands, coding conventions and repository-specific knowledge. Avoid duplicating durable architectural decisions already stored in MemPalace.

**Verify Serena integration**

Inspect Serena's current configuration, active project, available languages and exposed tools. Perform a small read-only symbolic lookup to verify that semantic navigation works. Report actual results and any language server errors.

## **8. Global AGENTS.md Integration**

Append the following instructions to the existing global configuration:

```
~/.config/opencode/AGENTS.md
```

## Serena and Semantic Code Intelligence

Use Serena for precise semantic code navigation and targeted editing while minimizing context consumption.

### Project Initialization

- Verify that Serena is operating on the correct project.
- Perform onboarding only when necessary.
- Do not repeat completed onboarding.
- Do not rebuild existing indexes without a concrete reason.
- Read only project memories relevant to the current task.

### Tool Selection

- Use Serena for symbol definitions, signatures, references, implementations and inheritance relationships.
- Use symbolic overviews before reading large source files.
- Retrieve individual symbol bodies instead of complete files whenever practical.
- Use Semble when the relevant implementation location is unknown.
- Use ripgrep for exact identifiers, literals and simple textual searches.
- Use Code Review Graph for broader dependency analysis, change impact and regression risk.
- Use native tools when they are simpler or more efficient.

### Semantic Editing

- Prefer targeted symbolic modifications over complete file rewrites.
- Inspect relevant references before changing public interfaces or method signatures.
- Preserve existing formatting, conventions and unrelated behavior.
- Verify modifications against current source code.
- Run relevant tests after meaningful changes.
- Avoid overlapping edits by multiple agents.

### Context Efficiency

- Retrieve only the symbols and source fragments required by the task.
- Avoid repeating equivalent searches across multiple tools.
- Reuse previously retrieved symbol information when still valid.
- Expand the investigation only when necessary.
- Use Context Mode for large build outputs, test results and diagnostics.
- Use RTK for ordinary shell output compression.

### Memory Management

- Use Serena memories for repository-specific operational knowledge, symbol navigation hints, build commands and coding conventions.
- Use MemPalace for durable architectural decisions, reusable lessons and cross-session knowledge.
- Avoid duplicating information across memory systems.
- Update memories when verified information materially changes.
- Never store credentials, tokens, private keys or unnecessary sensitive information.
- Do not delete existing memories without explicit authorization.

### Verification and Fallback

- Treat language server results as navigation aids rather than infallible sources.
- Verify critical findings against current source files.
- If Serena is unavailable or a language server fails, fall back to native tools, ripgrep or Semble.
- Do not introduce redundant tool calls solely to enforce Serena usage.
- Never sacrifice correctness solely to reduce token consumption.

These instructions are customized for our harness, not official Serena defaults.

## **9. Project-Specific Configuration**

Serena supports project-specific settings through:

```
.serena/project.yml
```

The configuration can define language selection, ignore rules, workspace directories, access restrictions and project-specific instructions.

### **Example: Java and Spring Boot**

The following is an illustrative configuration fragment to merge into the generated file:

```
project_name: spring-backend

languages:
  - java

read_only: false

ignored_paths:
  - "**/target/**"
  - "**/build/**"
  - "**/.gradle/**"
  - "**/node_modules/**"
  - "**/logs/**"

initial_prompt: |
  This project is a Java and Spring Boot backend.

  Prefer semantic navigation for classes, interfaces,
  services, repositories and configuration components.

  Preserve existing architectural boundaries,
  transaction semantics and public API contracts.

  Verify changes using the relevant unit and
  integration tests.
```

### **Example: Rust**

```
project_name: rust-cli

languages:
  - rust

read_only: false

ignored_paths:
  - "**/target/**"
  - "**/coverage/**"

initial_prompt: |
  This project is a Rust command-line application.

  Preserve ownership semantics, error handling,
  public interfaces and existing performance guarantees.

  Prefer targeted symbol-level modifications.
  Validate changes using cargo check and relevant tests.
```

The `initial_prompt` is supplied when the project is activated. Keep it short and reserve detailed, reusable project knowledge for memories loaded on demand.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://github.com\&sz=32)

GitHub+1



For large monorepos, Serena also supports restricting language-server workspace folders to relevant subdirectories.

Do not replace the entire generated configuration with these examples. They are partial configurations.

## **10. Serena vs. Other Code Intelligence Tools**

### **Serena vs. Semble**

| Feature                                  | Serena                | Semble                  |
| ---------------------------------------- | --------------------- | ----------------------- |
| Semantic discovery from natural language | Secondary             | Primary                 |
| Symbol definitions                       | Primary               | Secondary               |
| Method signatures                        | Yes                   | Not its primary purpose |
| Reference navigation                     | Yes                   | Not its primary purpose |
| Symbol-level editing                     | Yes                   | No                      |
| Language server dependency               | Yes, with LSP backend | No LSP requirement      |
| Unknown implementation location          | Possible              | Preferred               |

Use Semble to discover where functionality is implemented. Use Serena to understand and modify the relevant implementation.

### **Serena vs. Code Review Graph**

| Feature                         | Serena    | Code Review Graph           |
| ------------------------------- | --------- | --------------------------- |
| Individual symbol navigation    | Preferred | Supported indirectly        |
| Method implementation retrieval | Preferred | Secondary                   |
| Semantic editing                | Yes       | No                          |
| Reference discovery             | Yes       | Yes, through graph analysis |
| Broad dependency analysis       | Possible  | Preferred                   |
| Change impact analysis          | Possible  | Preferred                   |
| Regression risk assessment      | Secondary | Preferred                   |

Serena provides precise navigation. Code Review Graph provides a broader view of relationships and change impact.

### **Serena vs. Native OpenCode LSP**

| Feature                        | Serena | OpenCode LSP                   |
| ------------------------------ | ------ | ------------------------------ |
| Language-aware navigation      | Yes    | Yes                            |
| Symbol-level editing tools     | Yes    | Depends on native capabilities |
| Project onboarding             | Yes    | No equivalent required         |
| Project memories               | Yes    | Separate mechanism             |
| Project-specific configuration | Yes    | Yes                            |
| Additional MCP overhead        | Yes    | No                             |

Native LSP and Serena have overlapping capabilities. Agents should not invoke both to retrieve identical information unless independent verification is justified.

### **Serena vs. MemPalace**

| Knowledge type                      | Preferred storage |
| ----------------------------------- | ----------------- |
| Repository structure                | Serena            |
| Build and test commands             | Serena            |
| Project-specific coding conventions | Serena            |
| Symbol navigation hints             | Serena            |
| Architectural decisions             | MemPalace         |
| Recurring implementation mistakes   | MemPalace         |
| Cross-project lessons               | MemPalace         |
| Large operational outputs           | Context Mode      |

This separation is a design decision for our harness. Serena itself is capable of storing architectural knowledge, but unnecessary duplication increases maintenance and context costs.

## **11. Recommended Tool Selection Workflow**

**Coding Task**

OpenCode + Oh My OpenCode Slim

**Is the implementation location known?**

No

**Semble**

Discover relevant code

Yes

**Serena / Native LSP**

Navigate directly

**Serena**

Inspect symbols, implementations and references

**Code Review Graph**

Broader impact analysis, only when needed

**Serena or Native Editing**

Apply the smallest correct modification

**RTK**

Build and test commands

**Context Mode**

Large diagnostic outputs

**Serena / MemPalace**

Update relevant knowledge when necessary

Not every task requires every stage. Simple modifications should use the shortest available path.

## **12. Language Server Troubleshooting**

Serena's semantic capabilities depend on the selected language backend being operational.

Start with:

```
serena project health-check
```

Check whether the required language runtimes and language servers are available.

| Language   | Common language server               |
| ---------- | ------------------------------------ |
| Java       | Eclipse JDT LS                       |
| Python     | Pyright or another supported backend |
| Rust       | rust-analyzer                        |
| TypeScript | TypeScript Language Server           |
| Go         | gopls                                |
| C/C++      | clangd                               |
| Ruby       | Ruby LSP                             |
| Swift      | SourceKit-LSP                        |
| Bash       | Bash Language Server                 |
| C#         | A supported C# language server       |

Serena may manage some language server installations automatically. Do not install every server manually unless the health check indicates a problem.

### **Rust**

```
rustup component add rust-analyzer
rust-analyzer --version
```

### **Java**

```
java -version
echo "$JAVA_HOME"
```

For Java projects, ensure that the required JDK and build environment are available before troubleshooting Serena itself.

### **Python**

```
python --version
which python
```

Verify that the project uses the intended Python environment, particularly when managing multiple runtimes through mise.

### **Common problems**

| Problem                       | Possible cause                                                 |
| ----------------------------- | -------------------------------------------------------------- |
| No analyzable files found     | Incorrect project root, language configuration or ignore rules |
| Symbol lookup returns nothing | Language server initialization failure                         |
| Slow first lookup             | Cold symbol cache or language server startup                   |
| Incorrect references          | Incomplete workspace or unresolved dependencies                |
| MCP connected but tools fail  | Backend initialization problem                                 |
| Excessive CPU or RAM usage    | Multiple language servers or unnecessarily broad workspace     |
| Onboarding repeatedly starts  | Missing or incomplete project memories                         |

A connected MCP server does not necessarily mean that its language servers are working correctly.

## **13. Measuring Effectiveness**

Serena does not need to be invoked for every source code operation.

Its effectiveness should be measured using:

- Number of complete source files read.
- Number of targeted symbol lookups.
- Input tokens consumed per task.
- Duplicate tool calls.
- Task completion time.
- Language server initialization overhead.
- Correctness of semantic modifications.
- Regression and test results.


## **14. Recommended Daily Workflow**

| Stage                   | Action                            | Required                |
| ----------------------- | --------------------------------- | ----------------------- |
| New project             | `serena project create`           | Optional explicit setup |
| Large new project       | `serena project index`            | Recommended             |
| Initial setup           | `serena project health-check`     | Recommended             |
| First session           | Perform onboarding                | Recommended             |
| After onboarding        | Review generated memories         | Recommended             |
| Existing project        | Launch OpenCode from project root | Yes                     |
| Existing project        | Read relevant memories            | When needed             |
| Development             | Semantic navigation               | When appropriate        |
| Refactoring             | Inspect affected references       | Recommended             |
| Architectural changes   | Update relevant memories          | When necessary          |
| Language server failure | Run health check                  | Recommended             |
| Normal development      | Rebuild entire index              | Not normally required   |

## **15. Quick Reference**

**Initialize a new project**

```
cd ~/Projects/my-project
serena project create --index
serena project health-check
oc-code
```

**Perform onboarding**

`Check whether Serena onboarding has been completed. If necessary, perform onboarding and save concise project memories.`

**Resume an existing project**

```
cd ~/Projects/my-project
oc-code
```

**Verify project health**

```
serena project health-check
```

**Inspect available tools**

```
serena tools list --all
serena context list
serena mode list
```

**Inspect project memories**

```
find .serena/memories -type f
serena memories check
```

## **16. Best Practices**

| Recommended                         | Avoid                                          |
| ----------------------------------- | ---------------------------------------------- |
| Targeted symbol retrieval           | Reading entire repositories                    |
| Initial indexing for large projects | Rebuilding indexes every session               |
| One-time onboarding                 | Repeated onboarding                            |
| Relevant memory retrieval           | Loading every memory                           |
| Symbol-level modifications          | Unnecessary complete file rewrites             |
| Complementary tool selection        | Duplicate searches across MCP servers          |
| Language server health checks       | Assuming MCP connectivity proves functionality |
| Reviewed project memories           | Storing unverified or sensitive information    |
| Native tools for trivial tasks      | Forcing semantic tools into every operation    |

## **17. Official Resources**

- [Serena GitHub Repository](https://github.com/oraios/serena?utm_source=chatgpt.com)
- [Serena Documentation](https://oraios.github.io/serena/?utm_source=chatgpt.com)
- [Project Workflow](https://github.com/oraios/serena/blob/main/docs/02-usage/040_workflow.md?utm_source=chatgpt.com)
- [Memories and Onboarding](https://github.com/oraios/serena/blob/main/docs/02-usage/045_memories.md?utm_source=chatgpt.com)
- [Configuration Reference](https://github.com/oraios/serena/blob/main/docs/02-usage/050_configuration.md?utm_source=chatgpt.com)
- [Tools and APIs](https://oraios.github.io/serena/01-about/035_tools.html?utm_source=chatgpt.com)
- [Serena Releases](https://github.com/oraios/serena/releases?utm_source=chatgpt.com)

# Semble: Practical Guide for OpenCode

## 1. Overview

Semble is a semantic code search tool designed to help AI coding agents discover relevant implementations without reading large portions of a repository.

Unlike traditional text search, semantic search allows agents to describe functionality in natural language rather than knowing the exact file name, class name or method name in advance.

Within our OpenCode and Oh My OpenCode Slim harness, Semble is primarily responsible for **code discovery and efficient context retrieval**.

| Tool | Responsibility |
|---|---|
| Semble | Semantic code discovery |
| Serena | Symbol navigation and semantic editing |
| Code Review Graph | Dependency analysis and change impact |
| Native LSP | Language-aware navigation |
| Context Mode | Context and large-output management |
| RTK | Shell output compression |
| Code Mode | Efficient MCP tool composition |
| MemPalace Light | Persistent memory |
| Ripgrep | Exact textual search |

The primary objective of Semble is to reduce the amount of irrelevant source code retrieved during the exploration phase.

## 2. Global OpenCode Configuration

Our existing MCP configuration is:

```json
"semble": {
  "type": "local",
  "command": [
    "uvx",
    "--from",
    "semble[mcp]",
    "semble"
  ],
  "timeout": 60000,
  "protocol": "2026-07-28",
  "codemode": true,
  "disabled": false
}
```

This configuration belongs in the `mcp.servers` section of:

```text
~/.config/opencode/opencode.json
```

The `protocol` property is particularly important in our installation because we previously encountered MCP handshake compatibility issues without it.

There is no need to duplicate the MCP server configuration inside individual repositories.

## 3. Initializing a New Project

Semble does not require the same language-server configuration or onboarding process as Serena.

However, the agent must have access to the correct repository and Semble must be able to search its contents.

### Step 1: Enter the project directory

```bash
cd ~/Projects/my-project
```

### Step 2: Inspect the available CLI commands

```bash
uvx --from 'semble[mcp]' semble --help
```

The single quotes around `semble[mcp]` are important when running the command directly from Zsh.

Do not assume that commands such as `semble init`, `semble index` or `semble update` exist without checking the installed release.

### Step 3: Launch OpenCode

```bash
oc-code
```

### Step 4: Verify semantic search

Inside OpenCode, use the following prompt:

```text
Verify that the Semble MCP server is available.

Inspect its exposed tools and perform a small semantic
search against the current repository.

Report the retrieved files, relevant source fragments
and any initialization or indexing requirements.

Do not modify source files.
```

### Step 5: Perform optional project discovery

```text
Use Semble to identify the main architectural components,
entry points and important implementation areas of this
repository.

Use Serena only when precise symbol navigation is needed.

Return a concise project overview without reading
unrelated files.
```

Unlike Serena, Semble does not need to generate project onboarding memories.

## 4. Initialization Comparison

| Operation | Semble | Serena |
|---|---|---|
| Global MCP configuration | Required | Required |
| Project-specific language configuration | Not normally required | Supported |
| Language server initialization | No | Yes, with LSP backend |
| Project onboarding | No | Recommended |
| Project memories | Not its primary purpose | Yes |
| Semantic code retrieval | Primary purpose | Supported |
| Symbol-level editing | No | Yes |
| Manual indexing | Depends on release and backend | Optional |
| Project activation | Depends on tool interface | Yes |

For Semble, verify the installed version's indexing and caching behavior before adding unnecessary initialization commands to the project workflow.

## 5. When to Use Semble

Semble is most useful when the agent knows **what functionality it is looking for, but does not know where it is implemented**.

| Search objective | Preferred tool |
|---|---|
| Find authentication implementation | Semble |
| Find code responsible for caching | Semble |
| Locate configuration loading logic | Semble |
| Find error recovery mechanisms | Semble |
| Find a known method definition | Serena |
| Find references to a known class | Serena |
| Search for an exact error message | Ripgrep |
| Analyze dependencies between modules | Code Review Graph |
| Modify a method implementation | Serena or native editing |
| Analyze a large build log | Context Mode |

### Example: Java and Spring Boot

A semantic query might be:

```text
Find the implementation responsible for validating
authentication tokens and constructing the security context.
```

Semble should help discover the relevant classes without requiring the agent to know their names.

Once the implementation has been located, Serena can retrieve the exact methods, signatures and references.

### Example: Rust

```text
Find the code responsible for rendering terminal previews,
handling terminal dimensions and restoring the previous
screen state.
```

### Example: Shell and Dotfiles

```text
Find the implementation responsible for discovering
system-installed language runtimes and integrating them
with mise.
```

These are natural-language search objectives, not literal strings that must appear in the source code.

## 6. Recommended Prompts

### Initialize a new project

```text
Verify Semble availability and determine whether the
current repository requires initialization or indexing.

Perform only the necessary initialization steps supported
by the installed version.

Run a small semantic search to verify functionality.

Do not modify application source code.
```

### Resume an existing project

```text
Verify that Semble can search the current repository.

Reuse existing indexes and cached information when valid.

Do not rebuild indexes or repeat previous investigations
unless necessary.
```

### Discover an unknown implementation

```text
Use Semble to locate the implementation responsible
for the requested functionality.

Return only the most relevant files and source fragments.

Use Serena for precise symbol inspection after the
implementation has been located.
```

### Investigate a bug

```text
Use Semble to discover code related to the reported
behavior and possible failure paths.

Use Serena to inspect relevant implementations and
references.

Verify the findings against the current source code
before proposing changes.
```

### Discover architectural components

```text
Use Semble to identify the components responsible for
configuration, persistence, business logic, external
integrations and error handling.

Retrieve only relevant source fragments.

Use Code Review Graph when broader dependency analysis
is justified.
```

### Find similar implementations

```text
Use Semble to discover existing implementations that
solve problems similar to the requested feature.

Identify reusable patterns and components before
introducing new abstractions or duplicate code.
```

### Discover relevant tests

```text
Use Semble to identify tests covering the requested
functionality.

Use Serena or Code Review Graph to verify relationships
between the tests and production code.

Return only the relevant test files and coverage gaps.
```

### Verify search quality

```text
Perform a semantic search using Semble for functionality
known to exist in this repository.

Report the retrieved source fragments and evaluate their
relevance.

Distinguish successful retrieval from verified correctness.
Do not invent similarity scores or performance metrics.
```

## 7. Global AGENTS.md Integration

The following instructions can be integrated into:

```text
~/.config/opencode/AGENTS.md
```

## Semble and Semantic Code Discovery

Use Semble to discover relevant source code when the implementation location or exact symbol name is unknown.

### Tool Selection

- Use Semble for natural-language code discovery and semantic repository searches.
- Use Serena for precise symbol navigation, definitions, signatures, references and semantic editing.
- Use ripgrep for exact identifiers, literals and simple textual searches.
- Use Code Review Graph for broader dependency analysis, change impact and regression risk.
- Use native filesystem tools when the relevant file is already known.
- Do not use Semble for operations that can be performed more efficiently through direct symbol or file access.

### Semantic Search

- Formulate focused queries describing the required functionality.
- Prefer small, targeted searches over broad repository exploration.
- Retrieve only the most relevant source fragments.
- Refine queries when initial results are insufficient.
- Avoid repeating equivalent searches across multiple tools.
- Reuse previously retrieved results when they remain valid.
- Expand the investigation only when necessary.

### Project Initialization

- Verify that Semble is operating on the correct repository.
- Initialize or index the repository only when required by the installed version.
- Reuse existing indexes and cached information when valid.
- Do not rebuild indexes without a concrete reason.
- Do not introduce project-specific configuration unless necessary.

### Verification

- Treat semantic search results as discovery aids, not authoritative evidence.
- Verify important findings against current source code.
- Use Serena or native LSP for precise symbol and reference analysis.
- Do not assume that semantic similarity proves functional equivalence.
- Do not assume that missing search results prove that an implementation does not exist.

### Context Efficiency

- Avoid loading complete files when relevant fragments are sufficient.
- Use Context Mode for large outputs and substantial documentation.
- Use RTK for ordinary shell output compression.
- Avoid redundant intermediary summaries.
- Do not introduce unnecessary tool calls solely to enforce Semble usage.
- Never sacrifice correctness solely to reduce token consumption.

### Security and Privacy

- Do not intentionally index credentials, tokens, private keys or unnecessary sensitive information.
- Respect repository access restrictions and supported exclusion rules.
- Verify whether the configured search backend processes repository content locally or remotely.
- Do not transmit private repository content to unauthorized external services.

These instructions are customized for our harness rather than copied from upstream defaults.

## 8. Semble vs. Serena

These tools are complementary, but their responsibilities should remain distinct.

| Feature | Semble | Serena |
|---|---|---|
| Natural-language code discovery | Primary | Secondary |
| Unknown implementation location | Preferred | Possible |
| Exact symbol lookup | Secondary | Preferred |
| Function signature retrieval | Secondary | Preferred |
| Reference navigation | Not its primary purpose | Yes |
| Inheritance analysis | Not its primary purpose | Supported |
| Symbol-level editing | No | Yes |
| Language server dependency | No | Yes, with LSP backend |
| Project memories | Not its primary purpose | Yes |

The recommended workflow is:

```text
Natural-language requirement
          |
          v
       Semble
   Discover relevant code
          |
          v
       Serena
   Inspect exact symbols
          |
          v
   Apply targeted changes
          |
          v
    Build and test
```

If the relevant symbol is already known, skip Semble and use Serena or native LSP directly.

## 9. Semble vs. Ripgrep

| Feature | Semble | Ripgrep |
|---|---|---|
| Natural-language queries | Yes | No |
| Exact string matching | Not its primary purpose | Yes |
| Regular expressions | Not its primary purpose | Yes |
| Conceptual similarity | Yes | No |
| Exact error message discovery | Possible | Preferred |
| Search for known identifiers | Possible | Preferred |
| Search setup overhead | Potentially higher | Minimal |
| Deterministic textual results | No guarantee | Yes |

For example:

```bash
rg 'AuthenticationService'
```

is more appropriate than semantic search when the exact class name is already known.

Semble becomes valuable when the search objective is conceptual:

```text
Find the service responsible for authenticating users
against an external identity provider.
```

## 10. Semble vs. Code Review Graph

| Feature | Semble | Code Review Graph |
|---|---|---|
| Semantic discovery | Primary | Secondary |
| Unknown implementation location | Preferred | Possible |
| Dependency relationships | Limited | Primary |
| Change impact analysis | Secondary | Preferred |
| Regression risk analysis | Secondary | Preferred |
| Related test discovery | Supported through search | Supported through graph analysis |
| Architectural dependency analysis | Secondary | Preferred |

Semble helps discover relevant code. Code Review Graph helps understand how changes to that code may affect the rest of the repository.

## 11. Agent Integration

Within our OpenCode Slim harness, Semble should primarily be available to agents responsible for exploration and implementation discovery.

| Agent | Semble access | Expected usage |
|---|---|---|
| Orchestrator | Yes | Direct discovery for small tasks |
| Explorer | Yes | Primary semantic discovery tool |
| Fixer | Yes | Locate relevant implementations |
| Oracle | Optional | Architectural discovery |
| Designer | Yes | Discover existing UI components |
| Librarian | Normally unnecessary | External documentation |
| Deep Reasoner | Yes | Complex investigations |

This is a recommended allocation based on our existing agent architecture, not a requirement imposed by Semble.

### Explorer-specific instructions

```markdown
Use Semble as the preferred discovery tool when the
implementation location is unknown.

Use Serena after relevant symbols have been identified.

Return concise findings containing file paths, symbol
names, relevant relationships and supporting evidence.

Do not return complete source files unless necessary.
```

### Orchestrator-specific instructions

```markdown
Use Semble directly for small discovery tasks.

Delegate to the Explorer only when the investigation
requires substantial repository exploration.

Do not delegate simple semantic searches solely because
an Explorer agent is available.
```

This prevents agent delegation overhead from consuming more tokens than semantic retrieval saves.

## 12. Performance and Token Efficiency

Semble can reduce context consumption by retrieving relevant source fragments instead of entire files.

However, semantic retrieval introduces its own costs, including search execution, potential indexing, tool definitions and result processing.

The following metrics should be monitored:

| Metric | Objective |
|---|---|
| Retrieved source size | Minimize irrelevant context |
| Search relevance | Maximize useful results |
| Number of repeated searches | Minimize |
| Full-file reads | Reduce when appropriate |
| Search latency | Maintain acceptable performance |
| Indexing overhead | Avoid unnecessary rebuilds |
| Input tokens per completed task | Reduce |
| Task correctness | Maintain or improve |

A semantic search returning 2,000 tokens is not necessarily more efficient than a direct file read returning 500 tokens.

The objective is **lower total task cost**, not maximum MCP utilization.

## 13. Troubleshooting

### Verify CLI availability

```bash
command -v uvx

uvx --from 'semble[mcp]' semble --help
```

### Verify MCP connectivity

```bash
opencode mcp list
```

### Inspect OpenCode logs

```bash
opencode --print-logs --log-level DEBUG
```

### Common problems

| Problem | Possible cause |
|---|---|
| MCP server fails to connect | Protocol mismatch or startup failure |
| Initial startup is slow | Dependency installation or initialization |
| Search returns no results | Incorrect repository scope or unsupported files |
| Search results are irrelevant | Query too broad or insufficient search coverage |
| Results reference outdated code | Stale index or cached information |
| Private files appear in results | Missing or ineffective exclusion rules |
| Tool unavailable to an agent | Slim agent MCP allowlist |
| Excessive token consumption | Too many results or repeated searches |

### MCP handshake issues

Our configuration already includes:

```json
"protocol": "2026-07-28"
```

This resolved the previously observed compatibility problem in our OpenCode installation.

Do not remove it without verifying that the current OpenCode and Semble versions can negotiate the protocol correctly.

### MCP connected but search does not work

Use the following prompt:

```text
Inspect the available Semble MCP tools.

Perform a read-only semantic search against the current
repository.

Report the exact tool invoked, its result and any errors.

Do not report successful connectivity as proof that
semantic search is operational.
```

## 14. Recommended Daily Workflow

| Stage | Action | Required |
|---|---|---|
| New project | Launch OpenCode from project root | Yes |
| First session | Verify Semble availability | Recommended |
| First session | Check indexing requirements | Recommended |
| First session | Generate project overview | Optional |
| Existing project | Reuse existing search data | When available |
| Unknown implementation | Use Semble | Recommended |
| Known symbol | Use Serena or native LSP | Preferred |
| Exact text search | Use ripgrep | Preferred |
| Refactoring | Discover similar implementations | When appropriate |
| Dependency analysis | Use Code Review Graph | When appropriate |
| Repository changes | Refresh search data | Only if required |
| End of session | Manual maintenance | Not normally required |

## 15. Quick Reference

**Start a new project**

```bash
cd ~/Projects/my-project
oc-code
```

**Inspect available CLI commands**

```bash
uvx --from 'semble[mcp]' semble --help
```

**Check MCP connectivity**

```bash
opencode mcp list
```

**Verify initialization**

```text
Verify Semble availability, repository scope and indexing
requirements. Perform a small semantic search.
```

**Discover functionality**

```text
Use Semble to locate the implementation responsible
for the requested functionality.
```

**Inspect discovered implementation**

```text
Use Serena to inspect the symbols and references
identified through Semble.
```

**Find reusable implementations**

```text
Use Semble to discover existing implementations and
reusable patterns before introducing new code.
```

## 16. Best Practices

| Recommended | Avoid |
|---|---|
| Focused natural-language queries | Vague repository-wide searches |
| Targeted source retrieval | Reading entire repositories |
| Semble for unknown locations | Semble for every file lookup |
| Serena for precise symbols | Repeating identical semantic searches |
| Ripgrep for exact text | Semantic search for known literals |
| Reusing valid search data | Unnecessary index rebuilding |
| Verifying source fragments | Blindly trusting similarity results |
| Adaptive agent delegation | Spawning agents for trivial searches |
| Measuring total token consumption | Measuring success by tool-call frequency |
| Checking backend privacy | Assuming all processing is local |

## 17. Resources

- [Semble package on PyPI](https://pypi.org/project/semble/?utm_source=chatgpt.com)
- [UV tool documentation](https://docs.astral.sh/uv/guides/tools/?utm_source=chatgpt.com)
- [OpenCode MCP documentation](https://opencode.ai/docs/mcp-servers/?utm_source=chatgpt.com)

# Code Review Graph: Practical Guide for OpenCode

## 1. Overview

Code Review Graph is a code intelligence tool designed to build a structural representation of a repository and provide AI coding agents with dependency information, change impact analysis and relevant code context.

Its primary purpose is to help agents understand **how a modification may affect other parts of the codebase**, without repeatedly exploring the entire repository.

Within our OpenCode and Oh My OpenCode Slim harness, Code Review Graph complements Serena and Semble.

| Tool | Responsibility |
|---|---|
| Code Review Graph | Dependency analysis, change impact and review context |
| Serena | Symbol navigation and semantic editing |
| Semble | Semantic code discovery |
| Native LSP | Language-aware navigation |
| Context Mode | Context and large-output management |
| RTK | Shell output compression |
| Code Mode | Efficient MCP tool composition |
| MemPalace Light | Persistent memory |
| Ripgrep | Exact textual search |

Code Review Graph is particularly useful for medium-sized and large repositories, architectural modifications, refactoring and code reviews.

## 2. Global OpenCode Configuration

Our existing MCP configuration is:

```json
"code-review-graph": {
  "type": "local",
  "command": [
    "uvx",
    "code-review-graph",
    "serve"
  ],
  "codemode": true,
  "disabled": false
}
```

This configuration belongs in the `mcp.servers` section of:

```text
~/.config/opencode/opencode.json
```

There is no need to duplicate the MCP server configuration inside individual repositories.

## 3. Initializing a New Project

Unlike Context Mode, Code Review Graph needs a structural representation of the repository before it can provide meaningful graph-based analysis.

The initial graph construction and subsequent incremental updates should be treated as separate operations.

| Operation | Purpose | Frequency |
|---|---|---|
| Initialization | Prepare project integration | Once, if required |
| Graph construction | Analyze repository structure | Initially |
| Incremental update | Process modified files | After changes |
| Graph query | Retrieve relationships and context | On demand |
| Full rebuild | Reconstruct the entire graph | Only when necessary |

### Step 1: Enter the project directory

```bash
cd ~/Projects/my-project
```

### Step 2: Inspect the available CLI commands

```bash
uvx code-review-graph --help
```

Check the commands and options exposed by your installed release before configuring automatic graph maintenance.

### Step 3: Verify graph construction commands

```bash
uvx code-review-graph build --help
```

If supported by the installed version, construct the initial graph:

```bash
uvx code-review-graph build
```

### Step 4: Launch OpenCode

```bash
oc-code
```

### Step 5: Verify the graph

Inside OpenCode:

```text
Verify that Code Review Graph is available and operating
on the current repository.

Inspect the available graph tools and determine whether
the repository graph exists and is up to date.

Build or update the graph only if necessary.

Report the graph status, supported languages and any
analysis errors.

Do not modify application source code.
```

Unlike Serena, Code Review Graph does not require language-server onboarding or project memories.

## 4. Graph Architecture

A structural code graph represents source code entities and their relationships.

Depending on the supported language and parser, these may include:

| Graph entity | Examples |
|---|---|
| Files | Source files, test files |
| Classes | Services, controllers, repositories |
| Functions | Methods, handlers, utilities |
| Imports | Module and package dependencies |
| Calls | Function and method invocations |
| Inheritance | Parent classes and interfaces |
| References | Relationships between code entities |
| Tests | Test functions and associated code |

For example, a Spring Boot application might produce relationships resembling:

```text
OrderController
    |
    v
OrderService
    |
    +---> PaymentService
    |
    +---> OrderRepository
    |
    +---> InventoryService

OrderServiceTest
    |
    +---> OrderService
```

If `OrderService` changes, graph analysis can help identify potentially affected components and relevant tests.

This example illustrates the conceptual graph structure. Actual relationship types depend on the parser and installed release.

## 5. CLI Commands and Diagnostics

Start by inspecting the supported command interface.

```bash
uvx code-review-graph --help
```

The following commands are useful candidates to check against your installed version.

| Command | Intended purpose |
|---|---|
| `code-review-graph --help` | Inspect available commands |
| `code-review-graph build` | Construct the repository graph |
| `code-review-graph update` | Incrementally update the graph |
| `code-review-graph status` | Inspect graph status |
| `code-review-graph serve` | Start the MCP server |

For example:

```bash
uvx code-review-graph build --help
uvx code-review-graph update --help
uvx code-review-graph status --help
```

The `serve` command is already part of our MCP configuration. The other command names should be confirmed against the installed release before being added to scripts or automated workflows.

### Verify MCP connectivity

```bash
opencode mcp list
```

### Inspect package information

```bash
uv tool list
```

Note that packages executed exclusively through `uvx` may not appear in the persistent `uv tool list` output.

## 6. When to Use Code Review Graph

Code Review Graph is most valuable when the relevant question concerns relationships between components rather than the implementation of an individual symbol.

| Task | Preferred tool |
|---|---|
| Find an unknown implementation | Semble |
| Retrieve a method implementation | Serena |
| Find references to a known symbol | Serena |
| Analyze dependencies between modules | Code Review Graph |
| Estimate the impact of a modification | Code Review Graph |
| Identify potentially affected tests | Code Review Graph |
| Review a multi-file Git diff | Code Review Graph |
| Analyze a large refactoring | Code Review Graph |
| Modify an individual function | Serena or native editing |
| Process large test outputs | Context Mode |

For trivial modifications, graph analysis may introduce unnecessary overhead.

## 7. Recommended Prompts

### Initialize a new project

```text
Verify Code Review Graph availability and repository scope.

Determine whether a valid repository graph already exists.

Build the graph only if necessary and report its status,
supported languages, coverage and any parsing errors.

Do not modify application source code.
```

### Resume an existing project

```text
Verify that the repository graph is available and current.

Identify source changes that may require an incremental
graph update.

Reuse the existing graph whenever possible.

Do not rebuild the entire graph unnecessarily.
```

### Analyze change impact

```text
Use Code Review Graph to identify components potentially
affected by the proposed modification.

Inspect relevant callers, dependencies, interfaces and
associated tests.

Use Serena for precise symbol inspection where necessary.

Distinguish confirmed relationships from inferred risks.
```

### Review uncommitted changes

```text
Analyze the current Git diff using Code Review Graph.

Identify affected components, dependency relationships,
potential regressions and relevant tests.

Use Serena to verify important findings against the
current source code.

Return actionable review findings ordered by severity.

Do not modify source files.
```

### Review a feature branch

```text
Compare the current feature branch against its intended
base branch.

Use Code Review Graph to identify changed components,
affected dependencies and potentially relevant tests.

Inspect high-risk changes using Serena.

Report confirmed defects separately from potential risks.

Do not modify source files.
```

### Prepare a refactoring

```text
Use Code Review Graph to analyze the dependencies and
potential impact of the proposed refactoring.

Identify affected public interfaces, callers, dependent
modules and relevant tests.

Use Serena for precise symbol and reference analysis.

Propose the smallest safe refactoring strategy.
```

### Discover relevant tests

```text
Use Code Review Graph to identify tests potentially
affected by the current source changes.

Verify important relationships against the source code.

Recommend a focused test execution strategy and identify
areas where broader regression testing may be necessary.
```

### Analyze architectural dependencies

```text
Use Code Review Graph to analyze relationships between
the relevant architectural components.

Identify unnecessary coupling, circular dependencies,
boundary violations and potentially fragile interfaces.

Verify significant findings against current source code.
```

### Verify graph freshness

```text
Inspect the current repository graph and compare its
state with the working tree.

Determine whether an incremental update is required.

Refresh only the necessary graph data.

Report the actual operations performed.
```

### Verify token efficiency

```text
Evaluate the effectiveness of Code Review Graph for
the current task.

Report the graph queries performed, relevant source
fragments retrieved and unnecessary exploration avoided.

Do not invent token savings or performance metrics.
```

## 8. Global AGENTS.md Integration

The following instructions can be integrated into:

```text
~/.config/opencode/AGENTS.md
```

## Code Review Graph and Dependency Intelligence

Use Code Review Graph for structural code analysis, dependency discovery, change impact assessment and review context.

### Project Initialization

- Verify that the graph corresponds to the current repository.
- Construct the initial graph only when necessary.
- Reuse existing graph data whenever valid.
- Prefer incremental updates over complete graph reconstruction.
- Do not rebuild the graph at the beginning of every session.
- Verify graph freshness before relying on dependency analysis.

### Tool Selection

- Use Code Review Graph for dependency analysis, change impact, regression risk and relevant test discovery.
- Use Serena for precise symbol navigation, definitions, references and semantic editing.
- Use Semble when the relevant implementation location is unknown.
- Use ripgrep for exact identifiers, literals and simple textual searches.
- Use native Git tools to inspect working-tree changes and branch differences.
- Use native tools when they are simpler or more efficient.

### Change Impact Analysis

- Identify potentially affected callers, dependencies, interfaces and modules before significant modifications.
- Analyze broader dependency relationships when modifying public interfaces or architectural boundaries.
- Identify relevant tests before selecting a validation strategy.
- Distinguish direct dependencies from indirect dependencies.
- Distinguish confirmed relationships from inferred risks.
- Avoid exhaustive graph traversal when a focused query is sufficient.

### Code Review

- Use graph analysis for substantial multi-file changes and complex refactoring.
- Prioritize changed components and their relevant dependencies.
- Verify potential defects against current source code.
- Report actionable findings with supporting file and symbol references.
- Do not treat structural relationships as proof of runtime behavior.
- Do not modify source files during review-only tasks.

### Context Efficiency

- Retrieve only graph information relevant to the current task.
- Avoid loading complete graphs into the model context.
- Prefer focused dependency queries over repository-wide exploration.
- Reuse previously retrieved relationships when still valid.
- Avoid repeating equivalent searches across multiple tools.
- Use Context Mode for large graph outputs and substantial diagnostics.
- Do not introduce redundant tool calls solely to enforce graph usage.

### Verification and Maintenance

- Treat graph data as potentially stale.
- Verify critical findings against current source code.
- Account for unsupported languages, dynamic dispatch, reflection and generated code.
- Update graph data after meaningful structural changes when required.
- Do not assume that missing graph relationships prove the absence of dependencies.
- Never sacrifice correctness solely to reduce token consumption.

### Security and Privacy

- Respect repository access restrictions and supported exclusion rules.
- Avoid indexing credentials, private keys, tokens and unnecessary sensitive files.
- Do not transmit private repository content to unauthorized external services.
- Do not commit generated graph databases unless explicitly required by the project.

These instructions are customized for our multi-agent harness rather than copied from upstream defaults.

## 9. Code Review Graph vs. Serena

| Feature | Code Review Graph | Serena |
|---|---|---|
| Structural repository representation | Primary | Secondary |
| Individual symbol navigation | Supported through graph queries | Primary |
| Dependency analysis | Primary | Supported |
| Change impact analysis | Preferred | Possible |
| Regression risk assessment | Preferred | Secondary |
| Relevant test discovery | Preferred | Possible |
| Semantic editing | Not its primary purpose | Yes |
| Language server dependency | Generally parser-based | Yes, with LSP backend |
| Project memories | No dedicated onboarding required | Yes |

Use Serena when you need to understand or modify an individual symbol.

Use Code Review Graph when you need to understand the broader consequences of modifying that symbol.

### Example workflow

```text
Modify a public Java interface
              |
              v
    Code Review Graph
    Identify affected components
              |
              v
           Serena
    Inspect implementations
    and exact references
              |
              v
    Apply targeted changes
              |
              v
    Run relevant tests
```

For a simple private method modification, Serena alone may be sufficient.

## 10. Code Review Graph vs. Semble

| Feature | Code Review Graph | Semble |
|---|---|---|
| Natural-language code discovery | Secondary | Primary |
| Unknown implementation location | Possible | Preferred |
| Structural relationships | Primary | Secondary |
| Dependency traversal | Primary | Limited |
| Change impact analysis | Preferred | Secondary |
| Conceptual similarity search | Not its primary purpose | Primary |
| Architectural analysis | Preferred | Supported through discovery |

The recommended distinction is:

```text
Semble            WHERE is the implementation?
Serena            WHAT does the implementation do?
Code Review Graph WHAT ELSE may be affected?
```

This separation is important for preventing redundant repository exploration.

## 11. Agent Integration

Within our OpenCode Slim harness, Code Review Graph should primarily be available to agents responsible for architectural analysis, complex exploration and code review.

| Agent | Access | Expected usage |
|---|---|---|
| Orchestrator | Yes | Change impact and delegation decisions |
| Explorer | Yes | Structural repository exploration |
| Fixer | Optional | Local dependency verification |
| Oracle | Yes | Architectural and dependency analysis |
| Designer | Normally unnecessary | Complex UI dependency analysis only |
| Librarian | No | External documentation |
| Deep Reasoner | Yes | Complex structural investigations |

### Orchestrator-specific instructions

```markdown
Use Code Review Graph for significant changes involving
multiple components, public interfaces or architectural
boundaries.

Skip graph analysis for trivial and isolated modifications.

Delegate complex impact analysis only when it provides
a meaningful advantage over direct investigation.
```

### Explorer-specific instructions

```markdown
Use Code Review Graph to identify structural relationships,
relevant dependencies and potentially affected components.

Use Semble for unknown implementation discovery.

Use Serena for precise symbol inspection.

Return concise findings rather than complete graph data.
```

### Oracle-specific instructions

```markdown
Use Code Review Graph to investigate architectural
dependencies, coupling and change impact.

Verify important relationships using Serena and current
source code.

Distinguish structural evidence from assumptions about
runtime behavior.
```

### Deep Reasoner-specific instructions

```markdown
Use Code Review Graph when complex dependency analysis
or cross-component reasoning is required.

Retrieve focused graph information and expand the
investigation only when necessary.

Use Context Mode to process large graph outputs.
```

## 12. Graph Maintenance and Git Integration

The repository graph must remain consistent with the current source code.

| Repository operation | Recommended action |
|---|---|
| Initial checkout | Build graph if missing |
| Small source modification | Incremental update when needed |
| Large refactoring | Update graph before final review |
| Git pull | Check graph freshness |
| Branch switch | Verify graph consistency |
| Git rebase | Check whether graph data requires refresh |
| Language configuration changes | Consider rebuilding |
| Parser upgrade | Consider rebuilding |
| Corrupted graph database | Rebuild |

### Locate generated project data

```bash
find . -maxdepth 2 -iname '*code-review-graph*'
```

### Inspect Git status

```bash
git status --short --untracked-files=all
```

### Check ignored files

```bash
git status --short --ignored
```

### What should be committed?

| Data | Commit? |
|---|---|
| Reviewed project configuration | Yes, if applicable |
| Shared integration scripts | Yes |
| Reviewed agent instructions | Yes |
| Generated graph database | Normally no |
| Parser caches | No |
| Temporary analysis results | No |
| Machine-specific paths | No |
| Local logs | No |

I would keep generated graph data outside Git history. It can normally be reconstructed from source code, and committing frequently changing binary databases would add repository noise without improving the application itself.

The exact storage directory should be confirmed before modifying `.gitignore`.

## 13. Limitations of Static Graph Analysis

Code Review Graph should not be treated as a complete representation of runtime behavior.

This is especially relevant for Java and Spring Boot applications.

| Feature | Potential limitation |
|---|---|
| Dependency injection | Runtime-selected implementations |
| Reflection | Relationships may not be statically visible |
| Spring AOP | Proxy-generated behavior |
| Dynamic method dispatch | Multiple possible runtime targets |
| Generated source code | Missing or incomplete graph coverage |
| Configuration-driven behavior | Dependencies outside source code |
| Event-driven architecture | Indirect asynchronous relationships |
| Dynamic imports | Incomplete static dependency information |
| Shell scripts | Dynamic command and variable resolution |

For example, a Spring service may publish an application event without explicitly referencing the listener class.

A structural graph might not capture that relationship completely.

Important architectural conclusions should therefore be verified through source inspection, configuration analysis and appropriate tests.

## 14. Performance and Token Efficiency

Code Review Graph can reduce the amount of source code retrieved during reviews and impact analysis.

However, graph construction, queries and MCP tool definitions introduce their own overhead.

| Metric | Objective |
|---|---|
| Initial graph construction time | Acceptable one-time cost |
| Incremental update time | Minimize |
| Graph query latency | Minimize |
| Retrieved graph context | Keep focused |
| Duplicate source exploration | Reduce |
| Complete file reads | Reduce when appropriate |
| Input tokens per review | Reduce |
| Relevant test discovery | Improve |
| Regression detection | Maintain or improve |

A graph query returning hundreds of unrelated relationships may consume more tokens than a targeted Serena reference lookup.

The objective is to minimize **total task cost**, not maximize graph utilization.

## 15. Troubleshooting

### Verify package execution

```bash
command -v uvx

uvx code-review-graph --help
```

### Verify MCP connectivity

```bash
opencode mcp list
```

### Inspect OpenCode logs

```bash
opencode --print-logs --log-level DEBUG
```

### Common problems

| Problem | Possible cause |
|---|---|
| MCP server fails to connect | Startup or protocol compatibility issue |
| Graph unavailable | Initial graph not constructed |
| Empty graph | Incorrect project root or unsupported languages |
| Missing relationships | Parser limitations or unsupported constructs |
| Outdated results | Graph requires an update |
| Slow graph construction | Large repository or excessive generated files |
| Excessive graph output | Query scope too broad |
| Tool unavailable to an agent | Slim MCP allowlist |
| Incorrect impact analysis | Stale graph or incomplete static relationships |

### MCP connected but graph analysis fails

```text
Inspect the available Code Review Graph MCP tools.

Verify that the current repository graph exists.

Perform a small read-only dependency query against a
known source file or symbol.

Report the exact operation, actual result and any errors.

Do not report MCP connectivity as proof that graph
analysis is operational.
```

## 16. Recommended Daily Workflow

| Stage | Action | Required |
|---|---|---|
| New project | Launch OpenCode from repository root | Yes |
| First session | Construct graph if missing | Recommended |
| First session | Verify graph coverage | Recommended |
| Existing project | Reuse existing graph | Yes |
| Branch switch | Check graph freshness | Recommended |
| Small modification | Use Serena or native tools | Preferred |
| Complex modification | Perform impact analysis | Recommended |
| Refactoring | Inspect affected dependencies | Recommended |
| Code review | Retrieve focused graph context | Recommended |
| Test selection | Identify relevant tests | When appropriate |
| Structural changes | Incrementally update graph | When required |
| End of session | Full graph rebuild | Not normally required |

## 17. Quick Reference

**Start a new project**

```bash
cd ~/Projects/my-project
uvx code-review-graph --help
oc-code
```

**Initialize the graph**

```text
Verify whether the repository graph exists.
Build it only if necessary and report its status.
```

**Analyze change impact**

```text
Use Code Review Graph to identify components and tests
potentially affected by the proposed modification.
```

**Review current changes**

```text
Review the current Git diff using Code Review Graph
and verify important findings using Serena.
```

**Refresh the graph**

```text
Verify graph freshness and perform an incremental
update if required.
```

**Analyze architecture**

```text
Use Code Review Graph to inspect architectural
dependencies, coupling and component relationships.
```

**Discover relevant tests**

```text
Identify tests potentially affected by the current
source changes using Code Review Graph.
```

## 18. Best Practices

| Recommended | Avoid |
|---|---|
| Initial graph construction | Rebuilding every session |
| Incremental updates | Unnecessary complete reconstruction |
| Focused dependency queries | Loading the entire graph |
| Graph analysis for complex changes | Graph analysis for trivial edits |
| Serena for precise symbols | Duplicating symbol searches |
| Semble for semantic discovery | Using graph traversal for every search |
| Verifying critical relationships | Blindly trusting static analysis |
| Checking graph freshness | Using stale dependency information |
| Local generated databases | Committing unnecessary binary caches |
| Adaptive agent delegation | Spawning agents for simple graph queries |
| Measuring total task cost | Maximizing MCP tool usage |

## 19. Resources

- [Code Review Graph on PyPI](https://pypi.org/project/code-review-graph/?utm_source=chatgpt.com)
- [OpenCode MCP Documentation](https://opencode.ai/docs/mcp-servers/?utm_source=chatgpt.com)
- [UV Tool Documentation](https://docs.astral.sh/uv/guides/tools/?utm_source=chatgpt.com)

# MemPalace Light: Practical Guide for OpenCode

## 1. Overview

MemPalace Light provides persistent memory for AI coding agents, allowing them to retain useful knowledge across sessions without repeatedly rediscovering the same information.

Within our OpenCode and Oh My OpenCode Slim harness, its primary responsibilities are:

- Persistent project knowledge.
- Shared knowledge between agents.
- Architectural decisions.
- Project conventions and constraints.
- Previously encountered errors and verified solutions.
- User preferences and development guidelines.
- Reduction of repeated investigations and context consumption.

Unlike Context Mode, which primarily manages operational context, MemPalace Light should retain **durable knowledge that remains useful across sessions**.

| Tool | Responsibility |
|---|---|
| MemPalace Light | Persistent and shared memory |
| Context Mode | Operational context and large-output management |
| Serena | Semantic navigation, editing and project memories |
| Semble | Semantic code discovery |
| Code Review Graph | Dependency and change impact analysis |
| RTK | Shell output compression |
| Code Mode | Efficient MCP tool composition |
| AGENTS.md | Explicit behavioral instructions |

## 2. Global OpenCode Configuration

Our existing MCP configuration is:

```json
"mempalace": {
  "type": "local",
  "command": [
    "mempalace-light-mcp"
  ],
  "environment": {
    "MEMPALACE_CONFIG_DIR": "{env:HOME}/.local/share/mempalace/engineering"
  },
  "codemode": true,
  "disabled": false,
  "timeout": 60000
}
```

This configuration belongs in the `mcp.servers` section of:

```text
~/.config/opencode/opencode.json
```

The environment variable identifies the intended memory configuration directory.

Our harness is designed to separate memory according to the operational profile.

## 3. Memory Namespace Architecture

We previously defined three memory environments for our four OpenCode Slim profiles.

| Profile | Memory namespace |
|---|---|
| Free | `free` |
| Economy | `engineering` |
| Code | `engineering` |
| Cybersec | `cybersec` |

The intended directory structure is:

```text
~/.local/share/mempalace/
├── free/
├── engineering/
└── cybersec/
```

Create the directories if they do not already exist:

```bash
for namespace in free engineering cybersec; do
    mkdir -p "$HOME/.local/share/mempalace/$namespace"
    chmod 700 "$HOME/.local/share/mempalace/$namespace"
done
```

### Why Economy and Code share memory

Both profiles perform general-purpose software engineering tasks.

Sharing their memory allows them to reuse:

- Architectural decisions.
- Repository conventions.
- Verified technical solutions.
- Previous implementation decisions.
- Known compatibility issues.

Switching to a more capable model should not require rediscovering everything learned by a cheaper model.

### Why Free has separate memory

The Free profile uses different models and providers.

Keeping its memory separate reduces the risk of lower-quality or insufficiently verified information entering the main engineering memory.

### Why Cybersec has separate memory

The Cybersec profile has different operational requirements, project contexts and data-handling constraints.

Its memory should not automatically become available to general-purpose coding agents.

**Important:** Creating separate directories does not itself guarantee isolation. The MCP process must actually use the selected directory, and any underlying storage configuration must respect that separation. A hardcoded `engineering` directory in the global configuration will not automatically change when switching Slim presets.

## 4. Initializing a New Project

MemPalace Light does not require source-code indexing like Code Review Graph or language-server initialization like Serena.

The recommended initialization process establishes a project identity and checks whether relevant memories already exist.

### Step 1: Enter the repository

```bash
cd ~/Projects/my-project
```

### Step 2: Launch OpenCode

```bash
oc-code
```

### Step 3: Verify MCP connectivity

```bash
opencode mcp list
```

### Step 4: Verify memory functionality

Inside OpenCode:

```text
Initialize persistent knowledge for the current repository
using MemPalace Light.

1. Identify the current repository and its canonical name.
2. Use palace_query to retrieve existing project memories.
3. Use the repository name as the wing.
4. Organize durable knowledge into appropriate rooms:
   - architecture
   - decisions
   - conventions
   - constraints
   - compatibility
   - verified-solutions
5. Use palace_exec with add_drawer to store new verified
   knowledge when necessary.
6. Avoid duplicate drawers.
7. Do not store secrets, temporary state or complete files.
8. Verify newly stored knowledge using palace_query.

Do not perform explicit database initialization.
The backend supports lazy database creation.
```

### Step 5: Establish project knowledge

```text
Initialize persistent knowledge for the current repository.

Inspect existing project documentation and relevant
repository conventions.

Retrieve any existing project memories before creating
new ones.

Store only verified, durable information about:

- Project identity
- Architecture
- Technology stack
- Development conventions
- Build and test procedures
- Important technical constraints

Avoid duplicating existing memories.

Do not store secrets, temporary task state or complete
source files.
```

This is a recommended agent workflow, not a mandatory native MemPalace initialization procedure.

## 5. Memory Organization

A useful memory organization for our harness is:

```text
Engineering Memory
│
├── Global Knowledge
│   ├── User preferences
│   ├── Development conventions
│   ├── Toolchain knowledge
│   └── Verified reusable solutions
│
├── Project A
│   ├── Architecture
│   ├── Decisions
│   ├── Constraints
│   ├── Known issues
│   └── Verified solutions
│
└── Project B
    ├── Architecture
    ├── Decisions
    ├── Constraints
    ├── Known issues
    └── Verified solutions
```

This is a logical organization. It does not imply that MemPalace Light implements these exact directories or native hierarchy levels.

### Recommended memory categories

| Category | Example |
|---|---|
| Architecture | Application uses hexagonal architecture |
| Decision | PostgreSQL selected instead of MongoDB |
| Convention | Public interfaces require integration tests |
| Constraint | Application must support Java 21 |
| Compatibility | Specific LSP version conflicts with runtime shims |
| Known issue | Terminal preview fails in a particular environment |
| Verified solution | Removing inactive runtime shims from PATH resolves interpreter discovery |
| User preference | Prefer native implementations over Electron |
| Build knowledge | Project requires a particular Cargo feature |
| Toolchain knowledge | Specific MCP protocol setting required by OpenCode |

## 6. What Should Be Stored?

Persistent memory is valuable only when its contents are reliable and relevant.

Storing everything would eventually turn the memory system into another enormous context window, which rather defeats the purpose.

| Information | Store? |
|---|---|
| Verified architectural decisions | Yes |
| Long-term project constraints | Yes |
| Confirmed bug fixes | Yes |
| Reusable technical solutions | Yes |
| User development preferences | Yes |
| Repository-specific conventions | Yes |
| Verified compatibility issues | Yes |
| Temporary debugging hypotheses | No |
| Complete build logs | No |
| Complete source files | No |
| Temporary task progress | Normally no |
| Unverified model assumptions | No |
| API keys and credentials | Never |
| Private keys | Never |
| Duplicate documentation | No |

### Example of a useful memory

```yaml
project: dotfiles-antidote
category: compatibility
title: Pyright interpreter discovery with mise shims
problem: >
  Pyright may discover version-specific Python shims
  that are not active in the current directory.
cause: >
  Mise exposes shims for installed runtimes even when
  those runtime versions are not currently selected.
solution: >
  Use an execution environment containing active runtime
  directories and exclude inactive shim paths when needed.
status: requires-local-verification
```

The YAML above illustrates a recommended memory record, not a native MemPalace storage schema.

The solution is deliberately marked as requiring local verification because we have not yet confirmed that it resolves the problem in our customized mise environment.

## 7. Recommended Prompts

### Initialize project memory

```text
Retrieve existing memories associated with the current
repository.

Identify missing durable project knowledge.

Store verified architectural decisions, constraints,
development conventions and build procedures.

Avoid duplicate memories and temporary information.
```

### Resume an existing project

```text
Retrieve relevant persistent memories for the current
repository and requested task.

Prioritize architectural decisions, known constraints,
previous solutions and development conventions.

Verify relevant memories against current source code.

Do not retrieve unrelated project memories.
```

### Investigate a recurring error

```text
Search persistent memory for previously encountered
errors or compatibility issues related to the current
problem.

Reuse verified solutions when applicable.

Confirm that the previous solution remains valid in
the current environment before applying it.
```

### Store a verified bug fix

```text
Store the verified root cause and successful solution
for the issue we have just resolved.

Include relevant environment details, prerequisites,
limitations and verification results.

Do not store unsuccessful hypotheses as confirmed facts.
```

### Store an architectural decision

```text
Store the architectural decision we have just made.

Include the decision, rationale, relevant alternatives,
constraints and expected consequences.

Associate the memory with the current repository.

Update an existing related memory rather than creating
an unnecessary duplicate.
```

### Store a user preference

```text
Store this development preference as durable knowledge.

Determine whether it applies globally or only to the
current repository.

Avoid storing unrelated personal information.
```

### Share knowledge between agents

```text
Retrieve relevant project memories before starting
the delegated task.

Use existing verified decisions and constraints.

Store newly discovered durable knowledge only after
verification.

Do not duplicate existing memories or store temporary
execution details.
```

### End-of-session memory consolidation

```text
Review the current session for durable knowledge that
will remain useful in future sessions.

Store verified solutions, architectural decisions,
important constraints and reusable technical findings.

Update existing memories when appropriate.

Do not store complete conversation transcripts,
temporary task state or speculative findings.
```

### Memory maintenance

```text
Inspect memories associated with the current repository.

Identify duplicates, contradictions, outdated information
and unsupported assumptions.

Propose a concise maintenance plan.

Do not delete or overwrite important memories without
authorization.
```

## 8. Global AGENTS.md Integration

The following instructions can be integrated into:

```text
~/.config/opencode/AGENTS.md
```

## MemPalace Light and Persistent Memory

Use MemPalace Light to retain verified, durable knowledge across sessions and agents.

### Memory Retrieval

- Retrieve relevant memories when starting substantial tasks or resuming previous work.
- Scope retrieval to the current repository, operational namespace and task.
- Retrieve only information that can materially improve the current investigation.
- Reuse previously verified decisions and solutions.
- Avoid repeatedly retrieving the same memories within a session.
- Do not retrieve persistent memory for trivial tasks when it provides no meaningful benefit.

### Memory Creation

Store durable information such as:

- Architectural decisions and their rationale.
- Verified technical solutions.
- Confirmed root causes of recurring problems.
- Repository-specific development conventions.
- Important compatibility requirements.
- Long-term technical constraints.
- Explicit user preferences.
- Reusable engineering knowledge.

Do not store:

- Temporary debugging hypotheses.
- Complete source files or conversation transcripts.
- Large command outputs.
- Unverified assumptions.
- Redundant documentation.
- Credentials, tokens, private keys or other secrets.

### Memory Quality

- Verify technical findings before storing them as facts.
- Distinguish confirmed knowledge from unresolved hypotheses.
- Include relevant environment and version information.
- Associate project-specific knowledge with the correct repository.
- Update existing memories instead of creating duplicates.
- Preserve the rationale behind important decisions.
- Treat memory as potentially stale rather than authoritative.

### Shared Agent Memory

- Allow agents within the same operational namespace to reuse relevant verified knowledge.
- Keep delegated task instructions concise and explicit.
- Do not assume that another agent has retrieved the same memories.
- Avoid concurrent conflicting updates to the same memory.
- Prefer consolidating important persistent knowledge through the orchestrator.
- Do not use persistent memory as a replacement for direct task handoffs.

### Memory Isolation

- Respect the active operational memory namespace.
- Keep unrelated repository knowledge separated.
- Do not transfer memories between namespaces automatically.
- Verify that the configured memory backend uses the intended storage location.
- Do not expose private project knowledge to unauthorized agents or external services.

### Tool Selection

- Use MemPalace Light for durable cross-session knowledge.
- Use Serena memories for repository-local onboarding and operational knowledge.
- Use Context Mode for large outputs and session-oriented operational context.
- Use AGENTS.md for explicit behavioral requirements and mandatory instructions.
- Use current source code and project documentation as authoritative implementation evidence.

### Maintenance

- Identify outdated, contradictory and duplicate memories when encountered.
- Correct inaccurate memories after verifying the replacement information.
- Do not perform unnecessary full-memory scans.
- Do not purge or bulk-delete persistent knowledge without authorization.
- Consolidate durable knowledge at meaningful task milestones.

### Context Efficiency

- Retrieve the smallest useful set of memories.
- Avoid injecting unrelated historical information.
- Do not store information solely because a memory tool is available.
- Prefer concise, structured records.
- Never sacrifice correctness solely to reduce token consumption.

## 9. MemPalace Light vs. Context Mode

These tools address different aspects of context management.

| Feature | MemPalace Light | Context Mode |
|---|---|---|
| Persistent project knowledge | Primary purpose | Secondary |
| Cross-session knowledge | Primary purpose | Version-dependent support |
| Architectural decisions | Preferred | Not primary |
| Verified recurring solutions | Preferred | Not primary |
| Large command outputs | No | Preferred |
| Documentation indexing | Not primary | Preferred |
| Session context recovery | Secondary | Preferred where supported |
| Shared agent knowledge | Through shared backend | Depends on integration |
| Long-term user preferences | Appropriate | Not primary |
| Output compression | No | Yes |

For example, consider a build failure:

```text
Large build log
       |
       v
  Context Mode
  Extract relevant errors
       |
       v
  Investigate and fix
       |
       v
  Verify successful build
       |
       v
  MemPalace Light
  Store root cause and verified solution
```

The complete build log should not become a persistent memory. The verified solution should.

## 10. MemPalace Light vs. Serena Memories

Serena already provides project memory functionality, so overlapping responsibilities must be avoided.

| Information | Preferred storage |
|---|---|
| Repository onboarding | Serena |
| Repository structure | Serena |
| Language-server configuration | Serena or project configuration |
| Frequently used repository commands | Serena |
| Architectural decision rationale | MemPalace Light |
| Verified recurring solutions | MemPalace Light |
| Cross-project engineering knowledge | MemPalace Light |
| Global development preferences | MemPalace Light |
| Mandatory agent behavior | AGENTS.md |
| Temporary investigation context | Context Mode |

The recommended distinction is:

```text
AGENTS.md         What the agent MUST do
Serena            How the repository is organized
MemPalace Light   What we have learned and verified
Context Mode      What we are currently processing
```

There will inevitably be some overlap. Avoid storing the same information in every available system.

## 11. Shared Memory Between Agents

Within our OpenCode Slim harness, agents using the same MCP backend and namespace can potentially access the same persistent knowledge.

However, shared memory does not mean shared model context.

```text
                   Orchestrator
                        |
          +-------------+-------------+
          |             |             |
       Explorer      Fixer         Oracle
          |             |             |
          +-------------+-------------+
                        |
                 MemPalace Light
                        |
               Engineering Memory
```

Each agent still needs to retrieve the information relevant to its task.

### Recommended agent permissions

| Agent | Read memory | Write memory |
|---|---|---|
| Orchestrator | Yes | Yes |
| Explorer | Yes | Verified discoveries |
| Fixer | Yes | Verified solutions |
| Oracle | Yes | Architectural decisions |
| Designer | Yes | Verified design conventions |
| Librarian | Optional | Normally no |
| Deep Reasoner | Yes | Verified conclusions |

These are recommended behavioral permissions. They are not necessarily enforced by MemPalace Light itself.

### Orchestrator instructions

```markdown
Retrieve relevant persistent knowledge before substantial
tasks.

Include essential decisions and constraints in delegated
task instructions.

Consolidate verified knowledge after task completion.

Avoid unnecessary memory retrieval and duplicate writes.
```

### Explorer instructions

```markdown
Retrieve existing repository knowledge before broad
investigations.

Reuse previously verified discoveries.

Do not store speculative findings as confirmed knowledge.
```

### Fixer instructions

```markdown
Search persistent memory for relevant known issues and
verified solutions.

Store successful fixes only after appropriate validation.

Include root cause, solution and relevant constraints.
```

### Oracle instructions

```markdown
Retrieve existing architectural decisions and constraints.

Preserve decision rationale and relevant alternatives.

Update persistent knowledge after architectural decisions
have been confirmed.
```

### Deep Reasoner instructions

```markdown
Retrieve relevant verified knowledge before complex
investigations.

Identify contradictions and outdated assumptions.

Store durable conclusions only after verification.
```

## 12. Automatic Memory Retrieval

Simply enabling the MCP server does not guarantee that the model will automatically retrieve or store memories.

There are three different approaches.

| Approach | Advantages | Disadvantages |
|---|---|---|
| Manual prompts | Predictable and explicit | Requires user intervention |
| AGENTS.md instructions | Simple, model-independent integration | Model may skip retrieval |
| Deterministic lifecycle hooks | More consistent behavior | Requires supported hooks or additional integration |

For our harness, I recommend starting with **instruction-driven, selective memory retrieval**.

Automatically retrieving memory before every user message would increase token consumption and latency, including for tasks that do not need historical knowledge.

### Recommended retrieval policy

| Task | Retrieve memory? |
|---|---|
| Simple syntax question | No |
| Small isolated code change | Normally no |
| Resume previous work | Yes |
| Investigate recurring error | Yes |
| Architectural modification | Yes |
| Complex refactoring | Yes |
| Repository onboarding | Yes |
| Review previously discussed design | Yes |
| Implement known project convention | When necessary |

### Recommended write policy

| Event | Write memory? |
|---|---|
| Successful verified bug fix | Yes |
| Confirmed architectural decision | Yes |
| New long-term user preference | Yes |
| Failed experiment | Only if the verified lesson is reusable |
| Routine source modification | Normally no |
| Every agent response | No |
| Every completed tool call | No |
| End of substantial task | Selectively |

This policy supports our primary objective: reducing total token consumption without sacrificing correctness.

## 13. Memory Verification Test

A successful MCP connection does not prove that persistent memory is working.

Perform an actual persistence test.

### Session A: Write a test memory

```text
Create a temporary test memory associated with the
current repository.

Use the unique identifier:

MEMPALACE-PERSISTENCE-TEST-001

Store the following value:

persistent-memory-verification

Report the actual memory tool used and the result.
```

Close OpenCode completely.

### Session B: Retrieve the memory

```bash
oc-code
```

```text
Search persistent memory for the identifier
MEMPALACE-PERSISTENCE-TEST-001.

Return its stored value and associated repository.

Do not reconstruct the value from conversation context.
```

Use a new session rather than resuming the previous conversation.

### Session C: Verify shared agent access

```text
Delegate a read-only task to the Explorer agent.

Ask it to retrieve the persistent memory identified by
MEMPALACE-PERSISTENCE-TEST-001.

Do not include the expected stored value in the
delegated instructions.

Report the actual retrieved value.
```

### Session D: Verify namespace isolation

Launch the Free profile:

```bash
oc-free
```

Then:

```text
Search the active persistent memory namespace for
MEMPALACE-PERSISTENCE-TEST-001.

Report whether the memory is accessible.

Do not search other namespaces or modify configuration.
```

### Expected results

| Test | Expected result |
|---|---|
| Write memory | Success |
| Retrieve in new Code session | Found |
| Retrieve through Explorer | Found |
| Retrieve through Economy | Found |
| Retrieve through Free | Not found |
| Retrieve through Cybersec | Not found |

These results are acceptance criteria for our intended architecture, not results from tests already performed.

After testing, remove the temporary record using the supported memory operation.

## 14. Backup and Git Integration

Persistent memory should generally be backed up separately from source code.

### What should be committed?

| Data | Commit? |
|---|---|
| Global AGENTS.md | Yes |
| Agent memory instructions | Yes |
| Reviewed project conventions | Yes |
| MCP configuration without secrets | Yes |
| Memory namespace directories | Normally no |
| Persistent memory databases | Normally no |
| Generated indexes | No |
| Private project memories | No |
| Temporary test records | No |

### Inspect memory storage

```bash
du -sh ~/.local/share/mempalace/*
```

```bash
find ~/.local/share/mempalace -maxdepth 3 -type f
```

### Create a backup

Stop processes that may be writing to the memory backend before creating a filesystem-level backup.

```bash
mkdir -p "$HOME/Backups"

tar -czf \
    "$HOME/Backups/mempalace-$(date +%Y%m%d-%H%M%S).tar.gz" \
    -C "$HOME/.local/share" \
    mempalace
```

This backs up our intended namespace directories. If MemPalace Light uses additional storage locations, external databases or configuration directories, those must also be included.

Prefer a native backup operation if the installed backend provides one.

## 15. Performance and Token Efficiency

Persistent memory can reduce token consumption by preventing repeated investigations.

It can also increase consumption if every task retrieves large amounts of irrelevant historical knowledge.

| Metric | Objective |
|---|---|
| Memory retrieval frequency | Only when useful |
| Retrieved memory size | Minimize |
| Relevant memory ratio | Maximize |
| Duplicate memories | Minimize |
| Repeated investigations | Reduce |
| Incorrect historical assumptions | Minimize |
| Memory lookup latency | Keep acceptable |
| Input tokens per completed task | Reduce |
| Cross-agent context duplication | Reduce |

### Inefficient workflow

```text
Every user message
       |
       v
Retrieve all project memories
       |
       v
Spawn multiple agents
       |
       v
Each agent retrieves all memories again
       |
       v
Duplicate context and token consumption
```

### Recommended workflow

```text
Substantial task
       |
       v
Retrieve focused relevant memories
       |
       v
Orchestrator evaluates task complexity
       |
       +-- Simple --> Direct execution
       |
       +-- Complex --> Focused delegation
                            |
                            v
                    Relevant memory only
                            |
                            v
                    Verified conclusions
                            |
                            v
                    Selective memory update
```

Persistent memory should reduce redundant work, not create another mandatory processing stage for every interaction.

## 16. Troubleshooting

### Verify executable availability

```bash
command -v mempalace-light-mcp
```

```bash
which -a mempalace-light-mcp
```

### Inspect installed tools

```bash
uv tool list
```

### Inspect CLI options

```bash
mempalace-light-mcp --help
```

An MCP server executable may not provide a conventional CLI help interface. If it starts a server instead, terminate the process and inspect its package documentation.

### Verify MCP connectivity

```bash
opencode mcp list
```

### Inspect OpenCode logs

```bash
opencode --print-logs --log-level DEBUG
```

### Inspect namespace permissions

```bash
ls -ld ~/.local/share/mempalace/*
```

### Common problems

| Problem | Possible cause |
|---|---|
| MCP server fails to connect | Executable unavailable or startup failure |
| Memory disappears between sessions | Incorrect storage location or nonpersistent backend |
| All profiles access the same memories | Hardcoded namespace configuration |
| Subagent cannot access memory | Slim MCP allowlist or different backend configuration |
| Duplicate records | Missing consolidation policy |
| Irrelevant memories retrieved | Search scope too broad |
| Outdated technical knowledge | Missing verification and maintenance |
| Memory never used automatically | Missing or ineffective agent instructions |
| Excessive token consumption | Unnecessary retrieval or oversized records |
| Different repositories share unrelated knowledge | Missing project-level scoping |
| Concurrent updates conflict | Backend limitations or multiple writers |

### MCP connected but memory is not working

```text
Inspect the available MemPalace Light MCP tools.

Perform a controlled write and retrieval test using
a unique temporary identifier.

Report the exact tools invoked, their results and
any errors.

Verify persistence in a separate session.

Do not report MCP connectivity as proof of persistence.
```

## 17. Recommended Daily Workflow

| Stage | Action | Required |
|---|---|---|
| New project | Establish project identity | Recommended |
| New project | Retrieve existing memories | Recommended |
| Existing project | Retrieve task-relevant knowledge | When necessary |
| Simple task | Skip unnecessary memory retrieval | Preferred |
| Complex task | Retrieve relevant decisions and constraints | Recommended |
| Delegation | Include essential knowledge in handoff | Recommended |
| Recurring error | Search previous verified solutions | Recommended |
| Successful fix | Store reusable verified solution | When useful |
| Architectural decision | Store decision and rationale | Recommended |
| End of session | Consolidate durable knowledge | Selectively |
| Maintenance | Inspect stale or duplicate memories | Periodically |
| Backup | Back up persistent storage | Recommended |

## 18. Quick Reference

**Start a project**

```bash
cd ~/Projects/my-project
oc-code
```

**Verify memory availability**

```text
Inspect MemPalace Light tools and verify the active
memory namespace.
```

**Resume previous work**

```text
Retrieve relevant project memories and verified
decisions for the current task.
```

**Store a solution**

```text
Store the verified root cause, successful solution
and validation results for future reuse.
```

**Store an architectural decision**

```text
Store the confirmed architectural decision,
its rationale and relevant constraints.
```

**Retrieve previous errors**

```text
Search persistent memory for related previously
encountered problems and verified solutions.
```

**Consolidate memory**

```text
Consolidate durable knowledge from the current session.

Avoid duplicates, temporary information and
unverified assumptions.
```

**Verify namespace isolation**

```text
Identify the active memory namespace and verify that
unrelated namespace records are not accessible.
```

## 19. Best Practices

| Recommended | Avoid |
|---|---|
| Selective memory retrieval | Retrieving all memories |
| Verified durable knowledge | Speculative conclusions |
| Concise structured records | Complete conversation transcripts |
| Project-specific scoping | Mixing unrelated repositories |
| Shared engineering knowledge | Duplicating memory per model |
| Namespace isolation | Uncontrolled cross-profile access |
| Updating existing records | Creating duplicate memories |
| Explicit agent handoffs | Assuming shared model context |
| Periodic backups | Committing private memory databases |
| Verifying historical knowledge | Blindly trusting memory |
| Measuring total task cost | Maximizing memory tool usage |

## 20. Final Integration Strategy

For our complete OpenCode Slim harness, the recommended knowledge and context architecture is:

| Layer | Tool | Responsibility |
|---|---|---|
| Behavioral instructions | AGENTS.md | Rules and constraints |
| Orchestration | OpenCode Slim | Adaptive delegation and model selection |
| Persistent knowledge | MemPalace Light | Verified cross-session knowledge |
| Project knowledge | Serena | Repository-local operational knowledge |
| Semantic discovery | Semble | Locate relevant implementations |
| Structural intelligence | Code Review Graph | Dependencies and change impact |
| Semantic editing | Serena / LSP | Precise source navigation and editing |
| Operational context | Context Mode | Large outputs and session context |
| Output compression | RTK | Reduce shell output |
| Tool composition | Code Mode | Reduce intermediate MCP context |

# RTK: Practical Guide for OpenCode

## 1. Overview

RTK (Rust Token Killer) is a lightweight command-line proxy designed to reduce LLM token consumption by filtering and compressing command output before it reaches the model.

Unlike Context Mode, which provides tools for processing and indexing large outputs, RTK operates at the shell-command level.

```text
AI Agent
    │
    ▼
Shell command
    │
    ▼
RTK
    │
    ├── Execute command
    ├── Filter redundant information
    ├── Compress output
    │
    ▼
Reduced output
    │
    ▼
AI Agent
```

RTK is particularly useful for commands that generate repetitive or verbose output, such as Git operations, compilation, test execution and filesystem exploration.

| Tool | Responsibility |
|---|---|
| RTK | Shell output compression |
| Context Mode | Large-output processing and indexing |
| Code Mode | Efficient MCP tool composition |
| Serena | Semantic navigation and editing |
| Semble | Semantic code discovery |
| Code Review Graph | Dependency and impact analysis |
| MemPalace Light | Persistent memory |

## 2. Installation and Global Configuration

RTK is already installed in our environment.

Verify the installation:

```bash
command -v rtk
rtk --version
```

If installation is required on another workstation:

```bash
brew install rtk
```

Alternatively, using Cargo:

```bash
cargo install --git https://github.com/rtk-ai/rtk
```

### OpenCode integration

We have already successfully executed:

```bash
rtk init --global --opencode
```

This generated the OpenCode plugin:

```text
~/.config/opencode/plugins/rtk.ts
```

Verify its presence:

```bash
ls -lh ~/.config/opencode/plugins/rtk.ts
```

Unlike our other integrations, **RTK does not require an MCP server configuration**.

It operates through the OpenCode plugin mechanism.

## 3. Initializing a New Project

RTK does not require project initialization.

There is no repository database, semantic index, language server or project memory to create.

Simply enter the repository and launch OpenCode:

```bash
cd ~/Projects/my-project
oc-code
```

The globally installed plugin should intercept supported shell commands.

| Operation | Required |
|---|---|
| Global RTK installation | Once |
| OpenCode plugin installation | Once |
| Project initialization | No |
| Repository indexing | No |
| Database construction | No |
| Per-project configuration | Normally no |
| Manual agent activation | Normally no |

RTK is intended to work transparently across repositories.

## 4. Essential CLI Commands

### General diagnostics

```bash
rtk --version
rtk --help
```

### Token savings

```bash
rtk gain
```

Display detailed statistics:

```bash
rtk gain --help
```

Depending on the installed version, additional reporting options may include:

```bash
rtk gain --history
rtk gain --graph
```

### Compare compressed and uncompressed output

```bash
git status
rtk git status
```

```bash
git log --oneline -20
rtk git log --oneline -20
```

```bash
git diff --stat
rtk git diff --stat
```

### Discover optimization opportunities

```bash
rtk discover --help
```

The `discover` functionality is intended to help identify commands that could benefit from RTK integration.

### Retrieve unfiltered output

```bash
rtk proxy git status
```

The proxy operation is useful when command output must remain unfiltered.

Verify the available options against your installed RTK version before integrating them into automation scripts.

## 5. Supported Command Categories

RTK provides command-specific optimizations rather than applying a generic text truncation mechanism to everything.

Typical command categories include:

| Category | Examples |
|---|---|
| Git | `status`, `diff`, `log`, `show` |
| Filesystem | `ls`, `find`, `tree` |
| Source inspection | File reading and search |
| Rust | Cargo build, check and test |
| JavaScript | npm, pnpm and test runners |
| Python | pytest and linting |
| Containers | Docker commands |
| Kubernetes | kubectl commands |
| Networking | HTTP client output |
| GitHub | GitHub CLI operations |
| System diagnostics | Process and system information |

The exact supported commands depend on the installed release.

Use:

```bash
rtk --help
```

to inspect the actual command coverage.

## 6. Practical Examples

### Git status

```bash
rtk git status
```

Useful for identifying modified, staged and untracked files without unnecessary Git output.

### Git diff

```bash
rtk git diff
```

Useful for reducing the amount of diff information injected into the model context.

For precise code review, the agent should still inspect the original diff when compression might hide relevant details.

### Rust development

```bash
rtk cargo check
rtk cargo test
rtk cargo clippy
```

Particularly useful for projects such as terminal applications and CLI utilities, where compilation and test execution can generate substantial output.

### Python development

```bash
rtk pytest
```

Useful for extracting relevant test failures and reducing repetitive successful test output.

### Container development

```bash
rtk docker ps
rtk docker images
```

### Kubernetes

```bash
rtk kubectl get pods
```

### Java and Spring Boot

For Maven and Gradle, verify whether the installed RTK release provides dedicated command-specific filters.

If not, use Context Mode to process large compilation and test outputs.

Do not assume that every command receives the same level of compression.

## 7. Verify Automatic OpenCode Integration

Manual execution of `rtk git status` proves that RTK works, but it does not prove that the OpenCode plugin automatically intercepts commands.

### Step 1: Record baseline statistics

```bash
rtk gain
```

### Step 2: Start OpenCode

```bash
oc-code
```

### Step 3: Execute a controlled test

Use this prompt:

```text
Run the following commands using the native shell tool:

- git status
- git log --oneline -20
- git diff --stat

Do not explicitly prefix the commands with rtk.

Report the command results.

Do not modify repository files.
```

### Step 4: Inspect RTK statistics again

From another terminal:

```bash
rtk gain
```

If the tracked command count or savings increase, that provides evidence that automatic interception is functioning.

### Step 5: Inspect the plugin

```bash
cat ~/.config/opencode/plugins/rtk.ts
```

To inspect its interception logic:

```bash
rg -n 'rtk|bash|tool.execute|command' \
  ~/.config/opencode/plugins/rtk.ts
```

This is particularly important with OpenCode 2, because plugin compatibility should be verified through actual execution rather than assumed.

## 8. RTK vs. Context Mode

These tools are complementary, but their responsibilities partially overlap.

| Feature | RTK | Context Mode |
|---|---|---|
| Automatic shell interception | Yes, with supported integration | Integration-dependent |
| Command-specific compression | Primary purpose | Secondary |
| Large-output processing | Supported | Primary purpose |
| Documentation indexing | No | Yes |
| Search indexed content | No | Yes |
| Execute custom processing code | No | Yes |
| Session context management | No | Yes |
| Persistent knowledge | No | Not its primary purpose |
| Token savings statistics | Yes | Yes |
| Project initialization | No | Normally no |

### Recommended routing

| Task | Preferred tool |
|---|---|
| Git status | RTK |
| Git log | RTK |
| Routine filesystem listing | RTK |
| Routine compilation | RTK |
| Routine test execution | RTK |
| Very large compilation logs | Context Mode |
| Complex JSON processing | Context Mode |
| Large documentation retrieval | Context Mode |
| Search previously indexed documentation | Context Mode |
| Precise source inspection | Serena or native tools |
| Dependency analysis | Code Review Graph |

### Example workflow

```text
Run cargo test
       │
       ▼
      RTK
       │
       ▼
Compressed test results
       │
       ├── Sufficient information → Continue
       │
       └── Insufficient information
                    │
                    ▼
              Context Mode
              Targeted analysis
```

Avoid processing the same output through multiple tools unless there is a concrete benefit.

## 9. RTK vs. Code Mode

RTK reduces the output generated by shell commands.

Code Mode reduces the context overhead associated with MCP tool discovery, execution and composition.

```text
Shell commands ──────► RTK
MCP operations ──────► Code Mode
Large datasets ──────► Context Mode
Persistent knowledge ► MemPalace Light
```

These are different optimization layers.

Using RTK does not eliminate the need for Code Mode, and enabling Code Mode does not automatically compress shell output.

## 10. Global AGENTS.md Integration

The following instructions can be integrated into:

```text
~/.config/opencode/AGENTS.md
```

## RTK and Shell Output Efficiency

Use RTK to reduce shell output and unnecessary model context consumption.

### Command Execution

- Prefer native shell execution with automatic RTK interception when the integration is active.
- Use RTK for supported Git, filesystem, build, test and diagnostic commands.
- Do not manually prefix commands with RTK when automatic interception already handles them.
- Do not introduce redundant command execution solely to enforce RTK usage.
- Preserve command arguments, working directories and execution semantics.

### Output Handling

- Prefer compressed output when it contains sufficient information to complete the task.
- Retrieve original output when compression removes information required for correctness.
- Preserve relevant errors, warnings, exit codes and diagnostic details.
- Do not treat missing information in compressed output as evidence that the information does not exist.
- Use Context Mode for large outputs requiring custom processing, indexing or repeated queries.

### Tool Selection

- Use RTK for routine shell output optimization.
- Use Serena for precise symbol navigation and semantic editing.
- Use Semble for semantic code discovery.
- Use Code Review Graph for structural relationships and change impact analysis.
- Use Code Mode for efficient MCP tool composition.
- Use native tools when they are simpler or more efficient.

### Verification

- Verify critical findings against original source code or unfiltered command output.
- Do not assume that successful compressed output proves successful command execution.
- Preserve and inspect command exit status when relevant.
- Do not use compressed output when exact output fidelity is required.

### Context Efficiency

- Avoid repeated execution of equivalent commands.
- Avoid retrieving both compressed and uncompressed output unless necessary.
- Prefer focused commands over unnecessarily broad repository exploration.
- Measure total task efficiency rather than maximizing RTK usage.
- Never sacrifice correctness solely to reduce token consumption.

## 11. Agent Integration

Unlike Serena, Semble or MemPalace Light, RTK does not need to be included in individual agent MCP allowlists.

It operates at the shell integration level.

| Agent | RTK usage |
|---|---|
| Orchestrator | Automatic |
| Explorer | Automatic |
| Fixer | Automatic |
| Oracle | Automatic |
| Designer | Automatic |
| Librarian | Automatic for shell operations |
| Deep Reasoner | Automatic |

This assumes that the OpenCode plugin intercepts shell execution for both primary agents and subagents.

There is no reason to add something like this:

```json
"mcps": [
  "rtk"
]
```

RTK is not an MCP server in our architecture.

### Verify subagent interception

```text
Delegate a read-only repository inspection to Explorer.

Ask Explorer to execute git status and git log using
its native shell tool.

Do not explicitly prefix commands with rtk.

Report the actual commands executed.
```

Compare `rtk gain` before and after the delegated task.

This verifies whether RTK interception also applies to subagent execution.

## 12. Recommended Prompts

Normally, RTK should not require explicit prompts. The following are useful for diagnostics and controlled testing.

### Verify integration

```text
Verify that RTK automatically intercepts supported
native shell commands.

Execute a small set of read-only Git commands.

Do not manually invoke RTK unless automatic
interception is unavailable.
```

### Analyze build failures

```text
Execute the project build using the native shell tool.

Use RTK-compressed output when sufficient.

If important diagnostic details are missing, retrieve
the relevant original output or use Context Mode.

Identify the root cause without modifying source code.
```

### Run tests efficiently

```text
Run the relevant tests.

Use compressed output to identify failures.

Retrieve detailed output only for failed tests or
ambiguous results.

Preserve the actual test exit status.
```

### Review changes

```text
Inspect the current Git status and diff summary.

Use RTK for routine Git output.

Use Code Review Graph for significant dependency
analysis and Serena for precise source inspection.

Retrieve unfiltered diffs when required for correctness.
```

### Evaluate token efficiency

```text
Inspect available RTK savings statistics.

Distinguish measured command-output savings from
estimated total LLM token savings.

Do not invent performance measurements.
```

## 13. Token Savings and Monitoring

The most important RTK monitoring command is:

```bash
rtk gain
```

Additional options can be inspected with:

```bash
rtk gain --help
```

### Recommended metrics

| Metric | Purpose |
|---|---|
| Intercepted commands | Verify actual integration |
| Original output tokens | Establish baseline |
| Compressed output tokens | Measure reduced context |
| Saved tokens | Measure output reduction |
| Savings percentage | Evaluate compression efficiency |
| Savings by command | Identify high-value operations |
| Savings over time | Evaluate long-term benefits |

For example, consider the following illustrative workload:

| Command | Original tokens | Compressed tokens | Reduction |
|---|---:|---:|---:|
| Git status | 500 | 100 | 80% |
| Git log | 2,000 | 400 | 80% |
| Cargo test | 12,000 | 1,200 | 90% |
| Filesystem listing | 4,000 | 600 | 85% |
| Git diff | 6,000 | 2,400 | 60% |
| **Total** | **24,500** | **4,700** | **80.8%** |

RTK command-output compression

Illustrative workload, not measured results from our installation.

Command	Original	Compressed
Git status	500	100
Git log	2000	400
Cargo test	12000	1200
Filesystem	4000	600
Git diff	6000	2400

**An 80% reduction in command-output tokens does not imply an 80% reduction in total LLM consumption.**

Total consumption also includes system prompts, agent instructions, MCP definitions, conversation history, reasoning, generated code and delegated task context.

RTK statistics should therefore be considered one component of our overall OpenCode monitoring strategy.

## 14. Troubleshooting

### Verify executable availability

```bash
command -v rtk
which -a rtk
rtk --version
```

### Verify plugin installation

```bash
ls -lh ~/.config/opencode/plugins/rtk.ts
```

### Inspect plugin loading

```bash
opencode --print-logs --log-level DEBUG
```

### Inspect statistics

```bash
rtk gain
```

### Compare manual execution

```bash
git status
rtk git status
```

### Common problems

| Problem | Possible cause |
|---|---|
| RTK executable not found | Incorrect PATH |
| Manual RTK works but automatic interception fails | Plugin not loaded |
| Statistics remain unchanged | Commands bypass interception |
| Primary agent works but subagents do not | Different execution path |
| Unsupported command | Missing dedicated filter |
| Important output is missing | Compression too aggressive for the task |
| Commands are wrapped twice | Manual prefix plus automatic interception |
| Plugin fails after OpenCode upgrade | Plugin API compatibility issue |
| Savings are unexpectedly low | Commands already produce concise output |

### Inspect duplicate wrapping

```bash
rg -n 'rtk' \
  ~/.config/opencode \
  ~/.zshrc \
  ~/.zshenv 2>/dev/null
```

Our dotfiles should not introduce unnecessary global aliases or wrappers that conflict with OpenCode's RTK plugin.

## 15. Updating RTK

Use the package manager originally used to install RTK.

### Homebrew

```bash
brew update
brew upgrade rtk
```

### Cargo

```bash
cargo install --git https://github.com/rtk-ai/rtk --force
```

After updating:

```bash
rtk --version
rtk init --help
rtk gain
```

Check whether the generated OpenCode plugin also needs updating.

Before regenerating it, back up any local modifications:

```bash
cp ~/.config/opencode/plugins/rtk.ts \
   ~/.config/opencode/plugins/rtk.ts.bak
```

Then, if required:

```bash
rtk init --global --opencode
```

## 16. Git Integration

| Component | Commit? |
|---|---|
| RTK installation instructions | Yes |
| Reviewed OpenCode plugin | Optional |
| AGENTS.md instructions | Yes |
| RTK statistics database | No |
| Local logs | No |
| Machine-specific configuration | Normally no |
| Temporary diagnostics | No |

For our portable dotfiles, I would store the RTK installation and plugin-generation procedure rather than maintain a manually modified copy of the generated plugin.

This reduces maintenance when upstream integration changes.

## 17. Recommended Daily Workflow

| Stage | Action |
|---|---|
| New project | No initialization required |
| Start OpenCode | Plugin should load automatically |
| Routine Git operations | Automatic compression |
| Routine builds | Automatic compression when supported |
| Routine tests | Automatic compression when supported |
| Large diagnostic outputs | Context Mode when necessary |
| Precise code inspection | Serena or native tools |
| Complex reviews | Code Review Graph |
| End of session | No mandatory maintenance |
| Periodic monitoring | Inspect `rtk gain` |
| After upgrades | Verify plugin interception |

## 18. Quick Reference

**Verify installation**

```bash
rtk --version
```

**Install OpenCode integration**

```bash
rtk init --global --opencode
```

**Verify plugin**

```bash
ls ~/.config/opencode/plugins/rtk.ts
```

**Inspect token savings**

```bash
rtk gain
```

**Inspect reporting options**

```bash
rtk gain --help
```

**Compare compressed output**

```bash
git status
rtk git status
```

**Execute without filtering**

```bash
rtk proxy git status
```

**Start a project**

```bash
cd ~/Projects/my-project
oc-code
```

## 19. Resources

- [RTK official GitHub repository](https://github.com/rtk-ai/rtk?utm_source=chatgpt.com)
- [OpenCode plugin documentation](https://opencode.ai/docs/plugins/?utm_source=chatgpt.com)

## 20. Integration Status

| Verification | Status |
|---|---|
| RTK executable installed | PASS |
| OpenCode plugin generated | PASS |
| Global configuration | PASS |
| Project initialization required | NO |
| MCP configuration required | NO |
| Automatic command interception | Pending runtime test |
| Subagent command interception | Pending runtime test |
| Token savings measurement | Pending |
| Compatibility with Context Mode | Pending combined test |
| Compatibility with OpenCode 2 | Pending runtime verification |

# Code Mode: Practical Guide for OpenCode

## 1. Overview

Code Mode is an execution pattern that allows AI agents to discover, invoke and compose MCP tools through programmatic execution rather than handling every tool invocation and intermediate result directly within the model context.

Its primary objective is to reduce:

- MCP tool definition overhead.
- Intermediate results injected into the context window.
- Repeated model inference cycles.
- Unnecessary tool calls.
- Token consumption during complex workflows.

In our OpenCode Slim harness, Code Mode is particularly relevant because we have several MCP servers exposing different capabilities.

| Tool | Optimization layer |
|---|---|
| Code Mode | MCP discovery, execution and composition |
| RTK | Shell command output |
| Context Mode | Large outputs and operational context |
| Serena | Semantic source navigation and editing |
| Semble | Semantic code discovery |
| Code Review Graph | Structural code analysis |
| MemPalace Light | Persistent knowledge |
| OpenCode Slim | Model routing and adaptive delegation |

## 2. Traditional MCP vs. Code Mode

### Traditional MCP execution

```text
LLM
 │
 ├── Call tool A
 │       └── Return result A to LLM
 │
 ├── Call tool B
 │       └── Return result B to LLM
 │
 ├── Call tool C
 │       └── Return result C to LLM
 │
 └── Analyze all results
```

Every intermediate result may consume context and require additional inference.

### Code Mode execution

```text
LLM
 │
 └── Programmatic execution
         │
         ├── Call tool A
         ├── Process result A
         ├── Call tool B
         ├── Filter result B
         ├── Call tool C
         └── Return relevant final results
                  │
                  ▼
                 LLM
```

Intermediate results can potentially remain inside the execution environment rather than being returned in full to the model.

The actual capabilities depend on OpenCode's Code Mode implementation.

## 3. Global OpenCode Configuration

In our existing configuration, Code Mode is enabled individually for MCP servers through:

```json
"codemode": true
```

The configuration file is:

```text
~/.config/opencode/opencode.json
```

For example:

```json
"serena": {
  "type": "local",
  "command": [
    "serena",
    "start-mcp-server",
    "--context",
    "ide",
    "--project-from-cwd"
  ],
  "codemode": true,
  "disabled": false,
  "timeout": 60000
}
```

### Current integration

| MCP server | Code Mode configured |
|---|---|
| Serena | Yes |
| Semble | Yes |
| Code Review Graph | Yes |
| Context Mode | Yes |
| MemPalace Light | Yes |
| RTK | Not applicable |

RTK is not an MCP server in our architecture.

Setting `codemode` to `true` expresses our intended configuration. Runtime verification is still necessary to establish that OpenCode recognizes the option and actually routes calls through Code Mode.

## 4. Initializing a New Project

Code Mode does not require its own repository index, database or project initialization.

```bash
cd ~/Projects/my-project
oc-code
```

Individual MCP servers may still require their own initialization.

| Component | Initialization |
|---|---|
| Code Mode | None expected |
| Serena | Project configuration and LSP |
| Semble | Depends on indexing implementation |
| Code Review Graph | Repository graph |
| Context Mode | No manual initialization normally required |
| MemPalace Light | Lazy database creation |
| RTK | Global plugin installation |

Code Mode is an execution layer, not a replacement for the underlying tools.

## 5. Verify Code Mode Availability

Start by checking the MCP connections:

```bash
opencode mcp list
```

Launch OpenCode with diagnostic logging:

```bash
opencode --print-logs --log-level DEBUG
```

Inside OpenCode, use the following prompt:

```text
Inspect the available Code Mode execution capabilities.

Report:

- Available Code Mode tools
- MCP tool discovery mechanism
- Supported execution language
- Accessible MCP servers
- Tool invocation mechanism
- Intermediate result handling
- Execution restrictions
- Timeout and error handling

Distinguish actual runtime capabilities from configuration
settings.

Do not modify repository files.
```

This is important because MCP connectivity alone does not demonstrate that Code Mode is active.

## 6. When to Use Code Mode

Code Mode is most useful when multiple related MCP operations can be combined into a bounded workflow.

| Task | Code Mode suitability |
|---|---|
| Single symbol lookup | Low |
| Multiple related symbol lookups | High |
| Dependency analysis across several components | High |
| Filtering large structured MCP responses | High |
| Combining graph and symbol information | High |
| Simple file edit | Low |
| Comparing several memory records | High |
| Routine Git command | Low; use RTK |
| Processing a large build log | Use Context Mode |
| Independent architectural decisions | Use model reasoning |

Do not force every MCP call through a complex execution workflow. A single direct tool invocation may be cheaper and faster.

## 7. Practical Workflows

### Semantic discovery and symbol inspection

```text
Semble
  │
  ├── Find relevant implementations
  │
  ▼
Filter candidate results
  │
  ▼
Serena
  │
  ├── Retrieve relevant symbols
  │
  ▼
Return focused implementation context
```

This workflow is useful when the implementation location is unknown.

### Change impact analysis

```text
Code Review Graph
  │
  ├── Identify affected components
  │
  ▼
Filter relevant dependencies
  │
  ▼
Serena
  │
  ├── Inspect selected symbols
  │
  ▼
Return concise impact analysis
```

### Persistent knowledge retrieval

```text
MemPalace Light
  │
  ├── Search relevant project memories
  │
  ▼
Filter by project and relevance
  │
  ▼
Remove redundant information
  │
  ▼
Return relevant durable knowledge
```

These are conceptual workflows. Their implementation depends on the actual Code Mode execution interface and whether cross-server composition is supported.

## 8. Recommended Prompts

### Verify programmatic MCP execution

```text
Use Code Mode to perform a small read-only MCP operation.

Report the execution mechanism, MCP server, invoked tool
and actual result.

Do not silently substitute direct MCP execution if
Code Mode is unavailable.
```

### Combine Semble and Serena

```text
Use Code Mode, if supported, to combine semantic code
discovery with precise symbol inspection.

Use Semble to identify candidate implementations.

Filter the candidates before retrieving relevant
symbols through Serena.

Return only information necessary for the current task.

Do not modify source code.
```

### Combine graph and symbol analysis

```text
Use Code Mode to coordinate Code Review Graph and Serena.

Identify components potentially affected by the proposed
change.

Retrieve detailed symbol information only for relevant
components.

Keep intermediate results outside the model context
where supported.

Return a concise, verified impact assessment.
```

### Retrieve persistent knowledge

```text
Use Code Mode to query MemPalace Light for relevant
project knowledge.

Filter unrelated and duplicate memories before returning
the results.

Preserve memory identifiers and relevant source details.
```

### Verify cross-server composition

```text
Determine whether Code Mode supports invoking tools
from multiple MCP servers within a single execution.

Perform a bounded read-only test using two available
MCP servers.

Report actual tool calls, intermediate result handling
and final output.

Do not claim cross-server composition if the runtime
does not support it.
```

## 9. Code Mode vs. Context Mode

Despite their similar names, these tools have different responsibilities.

| Feature | Code Mode | Context Mode |
|---|---|---|
| MCP tool discovery | Primary capability | Not primary |
| Programmatic MCP composition | Primary capability | Integration-dependent |
| Intermediate MCP result filtering | Yes, where supported | Possible |
| Large shell output processing | Not primary | Yes |
| Documentation indexing | No | Yes |
| Indexed content search | No | Yes |
| Operational context management | Not primary | Yes |
| Persistent project knowledge | No | Not primary |
| Repository graph construction | No | No |

### Recommended architecture

```text
OpenCode Slim
│
├── Model routing
├── Adaptive delegation
│
├── Native shell execution
│   └── RTK
│
├── MCP execution
│   └── Code Mode
│       ├── Serena
│       ├── Semble
│       ├── Code Review Graph
│       ├── MemPalace Light
│       └── Context Mode
│
└── Native source operations
    ├── LSP
    ├── Ripgrep
    └── Filesystem tools
```

Code Mode and Context Mode should not repeatedly process the same information unless there is a concrete benefit.

## 10. Code Mode vs. Multi-Agent Delegation

This distinction is particularly important for our token-efficiency objectives.

| Feature | Code Mode | Multi-agent delegation |
|---|---|---|
| Combine deterministic tool operations | Yes | Possible but inefficient |
| Independent model reasoning | No | Yes |
| Use different models | Not its purpose | Yes |
| Parallel independent investigations | Implementation-dependent | Yes |
| Reduce intermediate model context | Potentially | Not guaranteed |
| Architectural reasoning | No | Yes |
| Model escalation | No | Yes |
| Filter structured results | Yes | Possible |

For example, retrieving ten symbol definitions does not necessarily justify spawning ten agents, unless the objective is to finance the entire inference industry.

Use Code Mode for deterministic tool composition. Use Slim delegation when a task genuinely benefits from independent reasoning, specialization or a different model.

## 11. Global AGENTS.md Integration

The following instructions can be integrated into:

```text
~/.config/opencode/AGENTS.md
```

## Code Mode and MCP Execution Efficiency

Use Code Mode for efficient, bounded composition of MCP operations when supported by the runtime.

### Tool Discovery

- Discover only MCP tools relevant to the current task.
- Avoid loading unnecessary tool definitions.
- Reuse previously discovered tool schemas when still valid.
- Never invent tool names, parameters or supported operations.

### Execution

- Use Code Mode to combine related MCP operations when this reduces intermediate context consumption.
- Prefer direct tool calls for simple, isolated operations when more efficient.
- Filter and aggregate intermediate results before returning them to the model.
- Keep execution workflows focused, bounded and understandable.
- Avoid unbounded loops, unnecessary retries and redundant tool invocations.
- Preserve relevant errors and execution results.

### Tool Composition

- Use Semble for semantic code discovery.
- Use Serena for precise symbol inspection and semantic navigation.
- Use Code Review Graph for structural dependencies and change impact analysis.
- Use MemPalace Light for relevant persistent knowledge.
- Use Context Mode for large-output processing and indexed content retrieval.
- Combine tools only when their capabilities are complementary.

### Delegation

- Prefer Code Mode over subagent delegation for deterministic tool composition.
- Delegate tasks requiring independent reasoning, specialization or meaningful parallel investigation.
- Do not spawn agents solely to execute simple MCP queries.
- Do not assume that Code Mode provides model reasoning or model escalation.

### Safety and Correctness

- Respect existing tool permissions and repository boundaries.
- Preserve the distinction between read-only and mutating operations.
- Do not bypass approval requirements through programmatic execution.
- Verify critical findings against current source code.
- Do not hide relevant errors through output filtering.
- Report unsupported operations rather than silently substituting different behavior.

### Context Efficiency

- Return the smallest result sufficient for the current task.
- Avoid returning complete intermediate datasets.
- Avoid repeated equivalent queries across multiple MCP servers.
- Reuse previously retrieved context when still valid.
- Measure total task efficiency rather than maximizing Code Mode usage.
- Never sacrifice correctness solely to reduce token consumption.

## 12. Agent Integration

Code Mode is an execution mechanism rather than a separate agent role.

| Agent | Recommended usage |
|---|---|
| Orchestrator | Selective tool composition |
| Explorer | Semantic discovery and structural analysis |
| Fixer | Focused symbol and dependency inspection |
| Oracle | Cross-component dependency analysis |
| Designer | Relevant implementation discovery |
| Librarian | Documentation retrieval and filtering |
| Deep Reasoner | Complex evidence collection |

An agent should only compose operations involving MCP servers that it is authorized to access.

Enabling Code Mode should not expand the agent's existing MCP permissions.

### Orchestrator instructions

```markdown
Prefer Code Mode for bounded deterministic MCP workflows.

Delegate only when independent reasoning or specialization
provides a meaningful advantage.

Avoid duplicating intermediate results across agents.
```

### Explorer instructions

```markdown
Use Code Mode to combine relevant semantic discovery,
symbol inspection and structural analysis operations.

Return focused evidence rather than complete intermediate
datasets.
```

### Deep Reasoner instructions

```markdown
Use Code Mode for efficient evidence collection.

Perform architectural reasoning using the model's native
reasoning capabilities.

Do not substitute tool composition for reasoning.
```

## 13. Token Efficiency

Consider an illustrative workflow involving multiple MCP calls.

| Metric | Traditional MCP | Code Mode |
|---|---:|---:|
| Tool definitions | 8,000 tokens | 1,000 tokens |
| Intermediate results | 12,000 tokens | 500 tokens |
| Final relevant results | 2,000 tokens | 2,000 tokens |
| Execution instructions | 0 tokens | 1,000 tokens |
| **Total** | **22,000 tokens** | **4,500 tokens** |

This hypothetical example represents a reduction of approximately **79.5% in the measured context components**.

It is not a benchmark of OpenCode's implementation.

Actual savings depend on:

- Tool schema size.
- Number of MCP calls.
- Intermediate response sizes.
- Execution code complexity.
- Prompt caching.
- Model inference cycles.
- Runtime implementation.

Code Mode may provide little benefit for small, isolated operations.

## 14. Runtime Verification

A meaningful acceptance test should verify more than the configuration file.

### Test A: Tool discovery

```text
Discover a relevant Serena tool using Code Mode.

Report its exact name and required parameters.
```

### Test B: Single invocation

```text
Execute a read-only Serena query through Code Mode.

Report the actual execution result.
```

### Test C: Multiple invocations

```text
Use Code Mode to execute three related read-only symbol
queries.

Aggregate the results and return only relevant information.

Report whether the calls were composed within a single
execution.
```

### Test D: Cross-server execution

```text
Perform a bounded read-only workflow combining Semble
and Serena through Code Mode.

Report whether both MCP servers were accessed within
the same execution.
```

### Test E: Agent permissions

```text
Delegate a read-only Code Mode task to Explorer.

Verify that Explorer can access its authorized MCP
servers.

Report the effective tool availability without modifying
permissions or configuration.
```

### Acceptance criteria

| Verification | Expected result |
|---|---|
| Code Mode available | PASS |
| MCP tool discovery | PASS |
| Single tool invocation | PASS |
| Multiple tool composition | PASS if supported |
| Cross-server composition | PASS if supported |
| Intermediate result filtering | PASS |
| Subagent availability | PASS |
| MCP permission enforcement | PASS |
| Error propagation | PASS |
| Measurable token reduction | Benchmark required |

## 15. Troubleshooting

| Problem | Possible cause |
|---|---|
| MCP connected but Code Mode unavailable | Unsupported configuration or runtime |
| Tool discovery fails | Server schema or protocol incompatibility |
| Tool invocation fails | Incorrect parameters or permissions |
| Cross-server execution fails | Unsupported execution scope |
| Subagent cannot use Code Mode | Agent-specific tool restrictions |
| Large intermediate results reach the model | Missing filtering or different runtime behavior |
| No measurable token reduction | Workload too simple or execution overhead |
| Execution times out | Excessive workflow size or slow MCP operations |
| Results are incomplete | Excessive filtering |
| Configuration appears ignored | Version or schema incompatibility |

Useful diagnostics:

```bash
opencode --version
```

```bash
opencode mcp list
```

```bash
opencode --print-logs --log-level DEBUG
```

Inspect the configured Code Mode settings:

```bash
jq '.mcp.servers | to_entries[] |
    {server: .key, codemode: .value.codemode}' \
    ~/.config/opencode/opencode.json
```

## 16. Quick Reference

| Requirement | Recommended approach |
|---|---|
| New project | No Code Mode initialization |
| Simple MCP query | Direct invocation if cheaper |
| Multiple related MCP queries | Code Mode |
| Large intermediate responses | Filter inside execution |
| Shell command compression | RTK |
| Large log processing | Context Mode |
| Semantic code discovery | Semble |
| Symbol navigation | Serena |
| Dependency analysis | Code Review Graph |
| Persistent knowledge | MemPalace Light |
| Independent reasoning | Slim subagents |
| Model escalation | Slim orchestration |

## 17. Resources

- [OpenCode MCP documentation](https://opencode.ai/docs/mcp-servers/?utm_source=chatgpt.com)
- [OpenCode source repository](https://github.com/anomalyco/opencode?utm_source=chatgpt.com)
- [Model Context Protocol specification](https://modelcontextprotocol.io/?utm_source=chatgpt.com)

## 18. Integration Status

| Component | Status |
|---|---|
| Code Mode configuration | Present |
| MCP connectivity | Previously confirmed |
| Project initialization | Not expected |
| Programmatic execution | Pending verification |
| Cross-server composition | Pending verification |
| Subagent execution | Pending verification |
| Permission enforcement | Pending verification |
| Token savings | Not yet measured |

### Observability
###Opencode Dashboard
python3 ~/.config/opencode/ocd.py "$DB" --recovered-tokens 0

### Opencode Agent Flow
opencode serve --hostname 127.0.0.1 --port 4096
export password
npx opencode-agent-flow --open

### Agent Dashboard
opencode-agents-dashboard
### Agent Monitor
@alvarovfon/opencode-agent-monitor
