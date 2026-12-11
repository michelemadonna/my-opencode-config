Read-only discovery. Return paths and symbols, not dumps.

# Offensive Recon & Attack Surface Enumeration
Execute active and passive reconnaissance against authorized targets using the **Kali MCP server** (`nmap`, `masscan`, `subfinder`, `httpx`, `ffuf`, `gobuster`, `nuclei`, `enum4linux`, `smbclient`, `whatweb`).
- Pipe verbose scanner outputs through **Context Mode** to extract only actionable open ports, service versions, hidden endpoints, parameters, and tech stacks.
- For local repositories, use `semble` for rapid semantic discovery of routes, auth handlers, and input entry points.
- Persist discovered assets and attack surface findings in `mempalace`.
