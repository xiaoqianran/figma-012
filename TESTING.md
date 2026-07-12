# TESTING.md

## Commands

```bash
flutter pub get
flutter analyze
flutter test
```

## What to test

| Kind | Where | Rule |
|------|--------|------|
| Unit | `test/domain/`, `test/data/` | Import **shipped** `lib/` types; assert real behavior |
| Widget | `test/presentation/` | Pump real `App` / pages when possible |
| Integration | optional later | Not required for scaffold goal |

## Anti-patterns (no test theater)

- Do not hard-code expected outputs without calling production code.
- Do not reimplement domain logic inside the test.
- Do not start past the unit under test (e.g. fake a mapper result then only check the fake).

## Scaffold bar

At least one pure Domain or Data test that exercises shipped code, plus a widget test that mounts the real app entry/shell.
