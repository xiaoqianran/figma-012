# TASKS.md — ordered work

## Scaffold (main / early commits)

| # | Task | Worktree / branch | Status |
|---|------|-------------------|--------|
| 0 | Agent docs | main | done |
| 1 | Flutter create + deps (`go_router`) | main | done |
| 2 | Core shell: Material 3 theme + `App` + `go_router` home | `figma-012-task-shell` / `task/shell` | done |
| 3 | Domain + Data skeleton (app config / design bridge port) | `figma-012-task-layers` / `task/layers` | done |
| 4 | Presentation home surface + unit tests on domain | `figma-012-task-home` / `task/home` | done |
| 5 | Wire Figma-read notes / theme seed from observed design | `figma-012-task-figma-bridge` / `task/figma-bridge` | done |
| 6 | Final polish: analyze/test green, PROGRESS | main | in progress |

## Layer ownership

| Layer | Owns | Must not |
|-------|------|----------|
| Presentation | Widgets, routes, listening to notifiers | HTTP / Figma MCP calls |
| Domain | Entities, pure logic, repository interfaces | Flutter UI imports (prefer pure Dart) |
| Data | Repository impls, mappers, local/remote sources | Widget trees |

## Figma source (observed when connected)

- File: **Cryptolly - Cryptocurrency Landingpage & Dashboard Starter Kit**
- Default page for landing work: `🎯 UI Landing Page` (`56:6`)
- Other pages: Dashboard, Components, Design Style, Cover
- Brand seed: paint style `Brand/Royalblue` → catalog `#246CF9`

Pixel-perfect full landing is **out of scope** for this scaffold goal; tasks prove layering + worktree loop + theme shell ready for later Figma-driven screens.
