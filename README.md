# DRAINWATCH

**Detect the Blockage Before the Flood.**

DRAINWATCH is an AI-powered civic infrastructure monitoring application built with **Flutter**, **Serverpod 4.2.0**, **PostgreSQL**, and **Gemini Vision**. It gives every public roadside drain a persistent digital history — **Drain Memory** — so communities can spot visible deterioration across time instead of filing isolated one-off complaints.

---

## Problem Statement

Municipal roadside drains often clog gradually with leaves, plastic litter, and silt days before heavy rain arrives. Traditional civic reporting apps capture isolated complaints without historical context, making it hard to distinguish recurring trouble spots, track whether a drain has deteriorated, or verify whether clearing worked.

## Solution: Drain Memory

Every monitored drain is registered once as a persistent `DrainPoint` with GPS coordinates and a chronological history of observations:

- **Day 1 (Simulated Demo):** Clear drain grate — baseline established (`index 0/100`).
- **Day 2 (Simulated Demo):** Moderate leaves and plastic litter — deterioration flagged (`index 53/100`).
- **Day 3 (Simulated Demo):** Significant debris and visible standing water — inspection alert generated (`index 95/100`).

> **Important safety & accuracy limits:** DRAINWATCH assesses **visible surface condition signals only**. It never claims to predict flooding from a single photograph and never infers underground pipe, culvert, or sewer conditions. All demonstration records are explicitly tagged `SIMULATED DEMO` (`isSimulated: true`), and local fallback outputs are explicitly tagged `DEVELOPMENT FALLBACK`.

---

## Architecture

```mermaid
flowchart LR
  subgraph Flutter["Flutter App (Material 3)"]
    UI["13 Screens + Responsive Nav"]
    GPS["GPS (Geolocator) + Camera (Image Picker)"]
    MAP["Interactive Drain Map (flutter_map / OSM)"]
  end

  subgraph Serverpod["Serverpod 4.2.0 Backend"]
    AUTH["Email OTP Auth IDP (JWT)"]
    EP["Drain / Observation / Alert / Profile Endpoints"]
    DM["Drain Memory Engine"]
    GV["Gemini Vision Service (server-side secret)"]
    SEED["Demo Seed Service (isSimulated=true)"]
  end

  subgraph Data["Persistence & Storage"]
    PG["PostgreSQL 16 (Embedded locally / Managed in Cloud)"]
    ST["Serverpod Cloud Storage (DB fallback locally)"]
  end

  GEMINI["Google Gemini Vision API (gemini-2.5-flash)"]

  UI --> EP
  GPS --> UI
  MAP --> EP
  AUTH --> EP
  EP --> DM
  EP --> GV
  EP --> SEED
  GV --> GEMINI
  EP --> PG
  EP --> ST
```

---

## Technology Stack

- **Frontend:** Flutter 3.50.4, Dart 3.14.4, Material 3, `google_fonts`, `flutter_map` + OpenStreetMap (no map API key needed), `geolocator`, `image_picker`, `shared_preferences`, `url_launcher`, `intl`
- **Backend:** Serverpod 4.2.0, Dart workspace, Email OTP Auth (`serverpod_auth_idp_server`), Serverpod Cloud Storage (with local `DatabaseCloudStorage` fallback)
- **Database:** PostgreSQL 16 (Serverpod embedded Postgres locally — no Docker required; managed Postgres on Serverpod Cloud)
- **AI:** Google Gemini Vision (`gemini-2.5-flash`) with strict structured JSON schema output and server-side key management

---

## Key Features

1. **Drain Memory Timeline:** Chronological visual history with progression chart, photo comparison, trend labels (`baseline`, `improved`, `unchanged`, `deteriorated`, `inconclusive`), and transparent heuristic scoring.
2. **Gemini Vision Structured Analysis:** Returns `debris_level`, `visible_water`, `blockage_indicators`, `image_quality`, `suitable_for_analysis`, `confidence`, `observations`, `inspection_recommended`, and `uncertainty_notes`.
3. **Documented Visible-Signal Index (0–100):**
   - Debris: `none=0`, `low=15`, `moderate=35`, `high=55`, `severe=75`
   - Visible water: `none=0`, `damp=8`, `shallow=16`, `significant=25`
   - Blockage indicators: `min(15, count * 5)` (total capped at `100`)
   - Returns `null` (`Inconclusive`) when an image is unsuitable or signals are unknown.
   - Explicitly **not** a flood probability prediction.
4. **Honest Development Fallback:** When `GEMINI_API_KEY` is not set, uploads are still saved and processed through a clearly labelled `dev-fallback` mode that never pretends to perform real computer vision.
5. **Interactive Drain Map & Directions:** Filterable OpenStreetMap markers (Clear / Monitor / Needs Inspection / Simulated Demo), GPS centering, and one-tap external directions.
6. **Alerts & Community Verification:** Automatic inspection alert creation on deterioration or high debris + standing water, community verification notes (`underReview`), and authorized resolution/dismissal for `verifier`, `admin`, or the drain creator.

---

## Screens Implemented (13)

1. Splash Screen
2. Onboarding (Drain Memory, AI Limits, Community Verification)
3. Login & Registration (Serverpod Email OTP Auth)
4. Home Dashboard (KPIs, recent drains, condition changes, nearby reports, AI & simulated banners)
5. Capture Drain (Camera / Gallery + existing or new drain registration)
6. GPS Location Confirmation (with permission-denial fallback & map tap picker)
7. AI Analysis Result (structured signals, index breakdown, uncertainty notes)
8. Drain Memory Timeline (progression chart + connected Day 1 → Day 2 → Day 3 cards)
9. Interactive Drain Map (`flutter_map` + filters + directions)
10. Drain Details (metadata, quick actions, alerts, timeline preview, verifications)
11. Inspection Alerts (status filters + priority chips)
12. Community Verification (outcome form + authorized resolution + audit trail)
13. User Profile (display name, neighborhood, role badge, stats, backend diagnostics, sign out)

---

## Data Models (`drainwatch_server/lib/src/models/`)

- `UserProfile` (`table: user_profile`) — linked to Serverpod Auth `userIdentifier`, role (`citizen` / `verifier` / `admin`)
- `DrainPoint` (`table: drain_point`) — unique code, coordinates, status, trend, observation count, `isSimulated`
- `Observation` (`table: observation`) — timestamped photo path, GPS coordinates, notes, `isSimulated`
- `AIAnalysis` (`table: ai_analysis`) — structured vision output, provider, `isFallbackAnalysis`, `severityScore`, `scoringBreakdown`, `conditionTrend`
- `Alert` (`table: alert`) — severity, status lifecycle, reason code, resolution tracking
- `Verification` (`table: verification`) — human ground outcome, notes, verifier identity

---

## API Overview (Serverpod Endpoints)

| Endpoint | Methods | Auth |
| --- | --- | --- |
| `drain` | `getSystemStatus`, `seedDemoData`, `listDrains`, `getNearbyDrains`, `getDrainDetail`, `getDashboardSummary` | Public read |
| `drain` | `createDrainPoint`, `updateDrainPoint` | Required |
| `observation` | `submitObservation` | Required |
| `observation` | `getObservationHistory`, `getObservationPhotoUrl`, `getObservationPhotoBytes` | Public read |
| `alert` | `listAlerts`, `getAlertDetail` | Public read |
| `alert` | `verifyAlert`, `resolveAlert` | Required (`resolveAlert` requires verifier/admin/creator) |
| `userProfile` | `getOrCreateMyProfile`, `updateMyProfile`, `getMyStats`, `listMyVerifications` | Required |
| `emailIdp` / `jwtRefresh` | Built-in Serverpod 4.2.0 Email OTP & JWT endpoints | Built-in |

---

## Local Setup & Installation

### Prerequisites
- Flutter 3.44+ (tested on 3.50.4)
- Dart 3.12+ (tested on 3.14.4)
- Serverpod CLI 4.2.0 (`dart install serverpod_cli`)
- No Docker required — Serverpod 4.2.0 uses embedded PostgreSQL 16 locally.

### Running Locally

1. **Install dependencies** (from `drainwatch/`):
   ```bash
   dart pub get
   ```
2. **Configure optional Gemini API key** (never commit secrets!):
   ```powershell
   $env:GEMINI_API_KEY="YOUR_GEMINI_API_KEY"
   ```
   Or set `geminiApiKey` in `drainwatch_server/config/passwords.yaml` (gitignored).
3. **Start the Serverpod backend** (from `drainwatch/`):
   ```bash
   serverpod start
   ```
   API runs on `http://localhost:8080`, Insights on `8081`, Web server on `8082`.
   *Note:* In development mode, email OTP verification codes are printed directly in the server console.
4. **Run the Flutter app** (from `drainwatch/drainwatch_flutter/`):
   ```bash
   flutter run -d chrome
   # or: flutter run -d windows
   # or on Android once cmdline-tools are installed in Android Studio
   ```

### Running Tests

```bash
# Backend unit + PostgreSQL integration tests
cd drainwatch_server
dart test -j 1

# Flutter widget tests & static analysis
cd ../drainwatch_flutter
flutter analyze --no-fatal-infos
flutter test
```

### Troubleshooting Notes (Windows + Serverpod 4.2.0)

1. **`postgres` package pinned to `3.8.0`:** The root `pubspec.yaml` overrides `postgres: 3.8.0` because `postgres 3.9.0` changed SQL array decoding to `List<T?>`, which breaks `serverpod_database 4.2.0`'s `PostgresDatabaseAnalyzer`.
2. **Windows embedded PostgreSQL `TimeZone: "UTC"` error:** If a fresh Serverpod 4.2.0 Windows `pg-binaries` bundle extracts `share\postgresql\timezone\UTC` as zero bytes, back it up and copy `share\postgresql\timezone\Etc\UTC` over `UTC`.

---

## Environment Variables & Secrets

See `.env.example`. **Never commit `config/passwords.yaml` or real API keys.**

| Variable | Location | Required | Purpose |
| --- | --- | --- | --- |
| `GEMINI_API_KEY` | Backend env var (or `geminiApiKey` in `passwords.yaml` / Serverpod Cloud password) | Optional (recommended) | Enables live Gemini Vision analysis |
| `SERVER_URL` | Flutter `--dart-define=SERVER_URL=...` | For deployed builds | Points Flutter app to deployed Serverpod API |

---

## Deployment (Serverpod Cloud)

1. Authenticate with Serverpod Cloud:
   ```bash
   serverpod cloud login
   ```
2. Launch the project (provisions managed PostgreSQL, applies migrations, hosts backend + optional Flutter web app):
   ```bash
   serverpod cloud launch
   ```
3. Set the production Gemini API secret securely:
   ```bash
   serverpod cloud password set geminiApiKey "YOUR_GEMINI_API_KEY"
   serverpod cloud deploy
   ```
4. Build Flutter pointing to the live endpoint:
   ```bash
   flutter build web --dart-define=SERVER_URL=https://YOUR-API-DOMAIN/
   ```

---

## Future Scope

- Push notifications for newly deteriorated monitored drains.
- Offline capture queue backed by Serverpod 4.2 client-side SQLite sync.
- Multi-angle photo guidance overlay in the camera screen.
- Municipal CSV/GeoJSON export for public works teams.
- Additional authentication providers (Google, Apple, GitHub) via `serverpod_auth_idp_server`.
- Android APK / Play Store release once Android `cmdline-tools` are installed.
