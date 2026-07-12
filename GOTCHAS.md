# GOTCHAS.md

## Scope

- Only touch `figma-012` or `figma-012-task-*` worktrees — not parent/sibling apps.
- Do not commit or hand-edit `.dart_tool/`, `build/`, `.idea/`, `.metadata`.

## Figma MCP

- Requires **Figma Desktop** + **figma-mcp-rust** plugin bridge and an open file.
- Read-only by default. Writes to the document are out of agent scope for this project.
- nodeIds in API use colon form (`56:6`); Figma URLs often use hyphens — convert before calls.
- If MCP is disconnected mid-task: stop inventing design values; use Material 3 seed + note here.

## Flutter / git

- Worktrees live beside main: `../figma-012-task-<name>` from repo root parent.
- After merge, remove worktree: `git worktree remove ../figma-012-task-<name>`.
- Windows path lengths: keep package name short (`figma_012` / `figma012` as needed for Dart package rules).

## Package name

- Directory is `figma-012` (hyphen). Dart package name cannot contain hyphens → use `figma_012` in `pubspec.yaml`.
