# ARCHITECTURE.md

## Goal

Flutter client scaffold for Figma-MCP-driven UI work (Cryptolly design kit as current Figma file). Presentation is thin; domain stays pure; data owns I/O and design-token adapters later.

## Layers

```text
┌─────────────────────────────────────┐
│ presentation  (go_router, widgets)  │
├─────────────────────────────────────┤
│ domain        (entities, ports)     │
├─────────────────────────────────────┤
│ data          (repos, sources)      │
└─────────────────────────────────────┘
```

### Presentation (`lib/presentation/`)

- Pages and feature widgets.
- Listens to `ValueNotifier` / `ChangeNotifier`.
- Navigation only via `go_router` config in `lib/core/router/`.

### Domain (`lib/domain/`)

- Entities and pure services (e.g. app config, validators).
- Abstract repository / design-bridge **ports** (interfaces).
- No `package:flutter` when avoidable so unit tests stay fast.

### Data (`lib/data/`)

- Implementations of domain ports.
- Future: map Figma-exported tokens / remote APIs.
- Scaffold: in-memory or static `AppConfigRepository`.

### Core (`lib/core/`)

- Theme (`ColorScheme.fromSeed`, light/dark).
- Router.
- Shared utilities.

## Entry

- `lib/main.dart` → `runApp(const Figma012App())`.
- `lib/app.dart` wires theme + router.

## Figma bridge (future-friendly)

Domain port describes “what the app needs” (title, seed color, feature flags). Data can later fill from MCP-exported tokens; presentation never talks to MCP directly.
