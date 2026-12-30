# DRAINWATCH — Flutter & Serverpod Project

DRAINWATCH ("Detect the Blockage Before the Flood.") is an AI-powered civic infrastructure monitoring application built with Flutter (frontend) and Serverpod 4.2.0 (backend + embedded PostgreSQL 16). Its core feature is **Drain Memory**: each roadside drain (`DrainPoint`) stores timestamped `Observation` photos, structured `AIAnalysis` results (via `GeminiVisionService` using `gemini-2.5-flash` with a clearly labelled `dev-fallback` mode when `GEMINI_API_KEY` is absent), historical comparisons (`DrainMemoryEngine`), inspection `Alert`s, and human `Verification` records.

The workspace pins `postgres: 3.8.0` in the root `pubspec.yaml` because `postgres 3.9.0` changed SQL array decoding to `List<T?>`, breaking `serverpod_database 4.2.0`'s `PostgresDatabaseAnalyzer`.

Simulated demo data is seeded idempotently by `DemoSeedService` with `isSimulated: true` and explicit `SIMULATED DEMO` UI labels. Never claim to predict flooding from a single photo or infer underground drain conditions.

The server and Flutter app run under the Serverpod runner, a background process per server package. The user attaches to it with `serverpod start`. There is no need to check if the server is running: make the changes and call the `serverpod` MCP tools as needed. If the server is not running, an informative error message will be received from the MCP server. Then call `tail_runner_logs` to learn whether it is still starting or why it stopped. If nothing is running, start it with `serverpod runner start` in `drainwatch_server`, which returns once the server is up and leaves it running for the user to attach to.

ALWAYS use the MCP server instead of the command line for the tasks below (when available):

- `create_migration` and `apply_migrations` for database (after you change data models).
- `create_repair_migration` if the database has drifted out of sync with the migrations.
- `tail_server_logs` to read logs from the server.
- `tail_runner_logs` to read the output of the runner itself.
- `tail_flutter_logs` to read the raw stdout/stderr of the Flutter app.
- `hot_reload` / `hot_restart` to reload or restart the server and the Flutter app.
- `spawn_flutter_app` to start a Flutter app declared under `serverpod: flutter_apps:` in the server `pubspec.yaml`.
- `get_flutter_app_dtd` (Dart tooling daemon) for connecting to the app through the `dart` MCP.

NEVER edit generated code (`lib/src/generated/` and `drainwatch_client/`). Change `.spy.yaml` models, endpoints, or `lib/server.dart` instead.

Checklist after doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- `create_migration` and `apply_migrations` (MCP - only if necessary)
- Do `serverpod` MCP `hot_restart` if required
- Run tests (`dart test -j 1` in `drainwatch_server`, `flutter test` in `drainwatch_flutter`)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.
