# MCP servers and connectors

Three tools reach Claude from outside. Canva and Google Workspace are account-level connectors. Zotero runs locally in each project.

## Summary

| Tool | Type | Set up in | Scope | Auth |
|------|------|-----------|-------|------|
| Canva | claude.ai connector | Settings, Connectors | Every project | Sign in to Canva |
| Google Workspace | claude.ai connector | Settings, Connectors | Every project | Sign in to Google |
| Zotero | Local MCP server | `.mcp.json` in the project | That project | Zotero 7 local access |

## Canva and Google Workspace

These are claude.ai connectors. Nothing lives in the kit's files.

1. Open claude.ai, then Settings, then Connectors.
2. Enable Canva and Google Workspace.
3. Sign in when prompted.

Once enabled they work in every project, including Claude Code sessions.

Use them for:

- Canva: slides and posters
- Google Workspace: Docs, Sheets and Slides

## Zotero

Zotero provides references to the writing workflow. The project's `.mcp.json` starts the server:

```json
{
  "mcpServers": {
    "zotero": {
      "command": "zotero-mcp",
      "env": { "ZOTERO_LOCAL": "true" }
    }
  }
}
```

### Install

```bash
uv tool install zotero-mcp-server
```

`scripts/install.sh` runs this if `zotero-mcp` is missing and `uv` is present.

### Zotero 7 setting

1. Open Zotero, then Settings, then Advanced.
2. Tick "Allow other applications on this computer to communicate with Zotero".

Without this, the server cannot reach Zotero.

### First run

Claude Code asks you to approve the project's MCP server the first time. Approve it.

## Authorising servers

Servers that need a login are authorised with `/mcp` in Claude Code. Open the menu, pick the server, and follow the sign-in steps.
