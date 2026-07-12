# AGENTS.md — figma-012

## Scope

- **Only this project tree**: `figma-012/` and intentional task worktrees `figma-012-task-*`.
- **Do not** edit parent `flutter_012` siblings, other `figma-0**` apps, `mcps/`, or shared artifacts.
- **Do not** modify `.dart_tool/`, `build/`, `.idea/`, `.metadata`.

## Stack (Flutter AI rules)

| Concern | Choice |
|--------|--------|
| Nav | `go_router` |
| State | `ValueNotifier` / `ChangeNotifier` — no Riverpod / GetX / Bloc |
| Data | Plain models + repository interfaces; `json_serializable` when needed |
| UI | Material 3, `ColorScheme.fromSeed`, light + dark |
| Layers | Presentation / Domain / Data under `lib/` |
| Log | `dart:developer` only |
| Naming | PascalTypes, camelMembers, `snake_files.dart` |

## Figma MCP (figma-mcp-rust)

- **Read-first (R0 only)** by default: metadata, selection, design_context, nodes, styles, variables, fonts, screenshots-in-memory.
- **Never** mutate the Figma document (no create/set/delete/move/rename…).
- nodeId format: colon `42:15` (not URL hyphens).
- If plugin disconnected: record in `GOTCHAS.md`, scaffold neutral Material 3 — do not invent pixels as “from Figma”.

## Commits

Alibaba-style prefixes, small steps:

- `feat:` / `fix:` / `refactor:` / `docs:` / `test:` / `chore:`

## Verification

```bash
flutter pub get
flutter analyze
flutter test
```

Prefer real unit tests that import shipped `lib/` code.

## Worktree workflow

1. List tasks in `TASKS.md`.
2. `git worktree add ../figma-012-task-<name> -b task/<name>` from main.
3. Implement only inside that worktree → analyze + test → commit.
4. Merge into main; remove worktree when done.
5. Update `PROGRESS.md`.

## Code layout

```text
lib/
  main.dart
  app.dart
  core/           # theme, router, shared
  presentation/   # pages, widgets
  domain/         # entities, use cases, ports
  data/           # repositories, DTOs, sources
test/
```
