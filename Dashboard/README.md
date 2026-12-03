# HR SaaS — Dashboard (Flutter Web)

HR, company admin, executives (read-only) and the Super Admin, in one role-based web app.
Backend: the shared Supabase project in `../hrapp/supabase/` (contract: `../hrapp/docs/BACKEND_API.md`).

## Run

```sh
cp env/dev.example.json env/dev.json      # fill SUPABASE_URL + SUPABASE_ANON_KEY (publishable key only)
flutter pub get
flutter run -d chrome --dart-define-from-file=env/dev.json
```

Demo logins (seed): company code `NILE-TECH` + `hala.ramadan@niletech.test` (HR + company admin),
`amr.elsherif@niletech.test` (executive, read-only). Super Admin: `/sa/login` + `sa@hrsaas.test`.
Password: `SEED_PASSWORD` from `../hrapp/supabase/.env`.

## Checks

```sh
../tool/dash_check.sh          # flutter analyze + all tests + theme sync with ../hrapp
dart run build_runner build    # after changing Freezed models
flutter gen-l10n               # after changing lib/l10n/*.arb (python3 ../tool/arb_add.py key=ar|en)
```

## Build

```sh
flutter build web --release --wasm --dart-define-from-file=env/prod.json
```

`--wasm` emits `main.dart.wasm` (skwasm) **and** the JS + CanvasKit fallback; browsers without WasmGC load the JS build automatically.

Measured (3 Dec 2026, Flutter 3.41.6):

| Artifact | Raw | gzip |
|---|---|---|
| `main.dart.js` | 4.5 MB | 1.30 MB |
| `main.dart.wasm` | 4.1 MB | 1.43 MB |
| Readex Pro (3 weights, bundled) | 0.27 MB | — |

CanvasKit/skwasm runtimes are fetched from Google's CDN by default (`build/web/canvaskit` is only used when self-hosting them).

## Deploy (Q14: one domain, tenant chosen at login by company code)

Any static host works. Requirements:

1. **SPA rewrite** — every path serves `index.html` (deep links like `/employees/…?tab=audit` and invite links `/set-password#…`).
   - Netlify: `web/_redirects` is already included (`/* /index.html 200`).
   - Vercel: `{"rewrites":[{"source":"/(.*)","destination":"/index.html"}]}` in `vercel.json`.
   - Firebase Hosting: `"rewrites":[{"source":"**","destination":"/index.html"}]`.
   - nginx: `location / { try_files $uri /index.html; }`.
2. **Cache headers**
   - `index.html`, `flutter_bootstrap.js`, `flutter_service_worker.js`, `version.json`: `Cache-Control: no-cache`.
   - Everything else under `assets/`, `canvaskit/`, `main.dart.*`, `icons/`: `Cache-Control: public, max-age=31536000, immutable` (file names change per build; if your host doesn't hash names, use `max-age=3600`).
   - Serve `.wasm` as `application/wasm`; for the wasm build also send `Cross-Origin-Embedder-Policy: credentialless` and `Cross-Origin-Opener-Policy: same-origin` (enables multi-threaded skwasm).
3. **Supabase Auth URL settings** — add the dashboard origin to *Site URL / Redirect URLs* so invite and reset links return to `/set-password`.
4. **Secrets** — only the publishable key ships in the bundle; never the service-role key.

## Structure

`lib/app` (router, guards, shell/sidebar) · `lib/core` (theme — identical to hrapp, models, l10n, widgets, data, export) ·
`lib/features/{auth,overview,employees,attendance,leaves,reports,settings,super_admin}`. Shared models/keys: `docs/SHARED_MODELS.md`.
