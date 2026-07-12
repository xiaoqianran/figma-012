# figma-012

Flutter scaffold for **Figma MCP-driven** UI work (Cryptolly design kit as the current Figma source).

## Stack

- Flutter 3 / Material 3 (`ColorScheme.fromSeed`, light + dark)
- Navigation: `go_router`
- State: `ValueNotifier` / controllers (no Riverpod / GetX / Bloc)
- Layers: Presentation → Domain → Data

## Run

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Layout

```text
lib/
  main.dart / app.dart
  core/           theme, router
  presentation/   pages + controllers
  domain/         entities, ports, pure services
  data/           repositories, Figma token catalog, mappers
```

## Figma

Read-only via **figma-mcp-rust**. Tokens freeze into `lib/data/figma/figma_token_catalog.dart` after MCP reads — the app does not call MCP at runtime.

Agent conventions: see `AGENTS.md`, `ARCHITECTURE.md`, `TASKS.md`.
