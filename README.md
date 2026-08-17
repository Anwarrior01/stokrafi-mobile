# Stokrafi Mobile App (Flutter)

Multi-tenant inventory & stock management client. Consumes the same NestJS REST +
WebSocket API as the web app, with the same JWT auth, multi-tenant scoping, i18n
(English / French / Arabic with RTL), and light/dark themes.

> Status: implemented in milestones. M1 (scaffold, auth, theming, i18n, app shell)
> is in place; M2–M5 (product/stock CRUD, reports, workers, chat, polish) follow.

## Prerequisites
- Flutter SDK (latest stable). Check with `flutter --version`.
- A running Stokrafi backend (see `../backend`).

## Run locally
```bash
cd mobile
flutter pub get
flutter run          # pick a device: Chrome, Android emulator, iOS simulator
```

The backend URL is defined in `lib/data/api_client.dart` (`kApiBaseUrl`):
- Same machine / desktop: `http://localhost:3001`
- Android emulator: `http://10.0.2.2:3001`
- Physical device: your dev machine's LAN IP, e.g. `http://192.168.1.20:3001`

## Run without installing Flutter (slow internet / no local SDK)
Two browser-based options — no download on your laptop:

1. **FlutLab.io** (easiest): go to flutlab.io → "Import from GitHub" → select this
   repo and the `mobile/` folder → press Run. It builds and runs Flutter **Web**
   in the browser. API calls need the backend reachable from the browser; for a
   quick UI/build check this is enough.
2. **GitHub Codespaces**: open the repo in Codespaces (the `.devcontainer`
   installs Flutter automatically). Then:
   ```bash
   cd mobile
   flutter pub get
   flutter build web --release
   flutter run -d web-server --web-port 8080
   ```
   Forward port 8080 to preview.

## Project structure
- `lib/app/` — routes/screens
- `lib/data/` — API client, auth repository, secure token storage
- `lib/domain/` — models + business-type taxonomy
- `lib/theme/` — design tokens (light/dark), mirrored from the web theme
- `lib/l10n/` — EN/FR/AR strings (RTL handled in `main.dart`)
- `lib/providers/` — app state (auth + theme + locale)
