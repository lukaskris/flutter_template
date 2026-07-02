# Flutter Starter Template

> Production-ready, feature-first Flutter starter for internal/company apps and super-apps.
> Clean Architecture · BLoC · Material 3 · Responsive · Smooth motion · Global toasts · Android & iOS.

![Flutter](https://img.shields.io/badge/Flutter-3.44-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green)

> Dart package: `flutter_template` · Android applicationId / namespace: `com.lukaskris.flutter_template`.
> Rename via `flutter pub run change_app_package_name:main com.yourorg.app` (Android) + a manual Dart rename to match your product.

---

## ✨ Features

- **Clean Architecture** — presentation → domain ← data, strict dependency rule. Domain is pure Dart.
- **Feature-first layout** — each feature owns its `data/ domain/ presentation/`. Scales to 50–100 features without a global `bloc/` graveyard.
- **BLoC** (`flutter_bloc` + `bloc_concurrency`) — feature-scoped blocs; only app-global ones (session `AuthBloc`) live at root.
- **Material 3** theme via `flex_color_scheme`, corporate-blue seed, **Roboto** through `google_fonts`. Light + dark.
- **Responsive** — own breakpoints/spacing/radius/layout tokens + `ResponsiveBuilder`. Phone → tablet → desktop.
- **Smooth, performance-safe motion** — centralized `AppDuration`/`AppCurve`, compositor-friendly transitions, capped staggered list entrance, `AnimatedSwitcher` for loading/content/empty/error.
- **Global toast** — `toastification` wrapped at root; call `AppToast.success/.error/.warning/.info(...)` from anywhere, no `BuildContext`.
- **go_router** with auth redirect guard + custom page transitions.
- **Dio** client: base URL, timeouts, auth + connectivity interceptors, debug-only pretty logging. `DioException` mapped to user-friendly `AppException`.
- **Secure storage** abstraction for tokens/session (`flutter_secure_storage`).
- **DI** via `get_it` (manual — compiles with zero codegen).
- **Sample flow**: Splash → Login → Home, with logout.
- **Tests**: usecase, bloc (`bloc_test`), widget — `mocktail`.
- Zero `dart analyze` issues. Debug APK builds clean.

---

## 🧱 Tech stack

| Concern | Package |
|--------|---------|
| State | `flutter_bloc`, `bloc`, `bloc_concurrency`, `equatable` |
| Routing | `go_router` |
| DI | `get_it` |
| Network | `dio`, `pretty_dio_logger` |
| Storage | `flutter_secure_storage`, `shared_preferences` |
| Theme/fonts | `flex_color_scheme`, `google_fonts` |
| Toasts | `toastification` |
| Platform/util | `connectivity_plus`, `package_info_plus`, `intl`, `logger` |
| Env | `envied` + `.env` (optional codegen) |
| Codegen (ready, optional) | `freezed`, `json_serializable`, `retrofit`, `injectable` + generators |
| Testing | `flutter_test`, `bloc_test`, `mocktail`, `integration_test` |

---

## 📁 Project structure

```
lib/
  main.dart                      # bootstrap: error zones, Bloc.observer/transformer, DI
  app.dart                       # MaterialApp.router + ToastificationWrapper + themes
  core/
    animation/   app_curve  app_duration  fade_slide_transition
    config/      env
    constants/   app_constants
    di/          injection       # manual get_it graph
    error/       app_exception  error_mapper  failure
    network/     api_result  dio_client  network_interceptors
    router/      app_page_transition  app_router  route_names
    storage/     secure_storage_service
    theme/       app_colors (ThemeExtension)  app_theme
    toast/       app_toast  app_toast_config  app_toast_type
    ui/          app_breakpoints  app_layout  app_radius  app_spacing
                 context_extensions  responsive_builder
    utils/       app_logger  validators
    widgets/     app_button  app_card  app_text_field  app_password_field
                 app_scaffold  app_loading_indicator  app_empty_state
                 app_error_state  app_state_switcher  app_animated_list_item
                 responsive_page_container
  features/
    auth/
      data/      datasources (remote, local)  models  repositories
      domain/    entities  repositories (contract)  usecases
      presentation/  bloc (auth_bloc/event/state)  pages (splash, login)  widgets
    home/
      presentation/  pages  widgets
```

### Layer rules
- **Domain** — entities, repository contracts, usecases. No Flutter/Dio/storage imports.
- **Data** — models (JSON), datasources, repository impls. Maps every low-level error to `AppException`. Never exposes `DioException` upward.
- **Presentation** — pages, widgets, BLoC. No business logic in UI. Side effects (toast, nav) via `BlocListener`.
- **Core** — shared infra only. Feature logic never leaks here.

### BLoC organization (super-app rule)
Feature blocs live in `features/<feature>/presentation/bloc/`. Only app-global cubits/blocs (session, theme, locale, connectivity) may live at root. Adding a feature = adding one folder; `core/` is untouched.

---

## 🚀 Getting started

### Prerequisites
- Flutter 3.44+ / Dart 3.12+ (`flutter --version`)
- A device or emulator

### Install & run
```bash
flutter pub get
flutter run
```

### Demo login
```
Email:     admin@morry.app
Password:  password123
```
On the login screen tap **Fill demo credentials**.

> `AuthRemoteDataSource` is a mock so the app runs offline. Swap the body for a real `dio.post('/auth/login', ...)` — `AuthResponseModel.fromJson` already matches `{ "token": "...", "user": {...} }`.

---

## ⚙️ Configuration

Defaults are compile-time (`lib/core/config/env.dart`), overridable with `--dart-define`:
```bash
flutter run \
  --dart-define=API_BASE_URL=https://api.example.com \
  --dart-define=APP_ENV=production
```
`.env` + `envied` are wired for teams that prefer build-time env files (see `.env.example`). Never commit real secrets.

---

## 🧪 Testing

```bash
flutter test                  # unit + widget tests
flutter test --coverage       # generates coverage/lcov.info
```
Sample coverage: `LoginUseCase`, `AuthBloc` (session check / login success+failure / logout), `LoginPage` widget.

---

## 📱 Build

```bash
flutter build apk --debug        # Android
flutter build apk --release
flutter build ios --debug --no-codesign
flutter build ipa --release      # iOS (requires signing)
```

---

## 🛠️ Code generation (optional)

The starter ships hand-written immutable classes so it **runs with zero codegen**. To adopt `freezed` / `json_serializable` / `retrofit` / `injectable`:
```bash
dart run build_runner build --delete-conflicting-outputs
dart run build_runner watch --delete-conflicting-outputs   # during development
```

---

## 🎨 Theming & design tokens

- Tokens: `AppSpacing` (4/8/16/24/32/48), `AppRadius` (8/12/16/20/pill), `AppDuration` (150/250/350ms), `AppLayout` (compact/medium/expanded padding, max form 420 / content 1080).
- Breakpoints: compact `<600`, medium `600–840`, expanded `≥840`.
- Motion: `AppCurve.easeOut / easeIn / emphasize`. Transitions use opacity + transform only (compositor-friendly).
- Semantic colors via `ThemeExtension<AppColors>` (success/warning/info/danger/brand) — `AppColors.of(context)`.
- All widgets read `Theme.of(context)`; no hardcoded palette.

> For production, bundle Roboto `.ttf` under `assets/fonts/` and drop `google_fonts` to remove the runtime font fetch.

---

## 🔔 Global toasts

`ToastificationWrapper` is mounted in `app.dart`. Call from anywhere — bloc listeners, error handlers:
```dart
AppToast.success('Saved');
AppToast.error('Could not sign in.');
AppToast.warning('Check your connection.');
AppToast.info('New version available');
```
Never call from the domain layer; map API errors to friendly messages first.

---

## 🧭 Routing

`go_router` (`lib/core/router/app_router.dart`) with an auth redirect guard driven by `AuthBloc`:

| Status | Location | Redirect |
|--------|----------|----------|
| initial / checking | any | `/splash` |
| authenticated | splash or login | `/home` |
| unauthenticated / failure | not `/login` | `/login` |

Routes: `/splash`, `/login`, `/home` (names in `route_names.dart`). Transitions in `app_page_transition.dart` (fade, fade+slide, slide-from-right, slide-from-bottom).

---

## 🌐 Network

`Dio` (`lib/core/network/dio_client.dart`):
- Base URL + timeouts from `Env`.
- Interceptors (ordered): **connectivity** (rejects offline requests early) → **auth** (Bearer token from secure storage) → **pretty logger** (debug only).
- `error_mapper.dart` turns `DioException` into `AppException` (`NetworkException`, `TimeoutException`, `UnauthorizedException`, `NotFoundException`, `ServerException`, …).
- Repositories return `ApiResult<T>` (`ApiSuccess` / `ApiFailure`) so callers pattern-match instead of try/catch.

---

## 📦 Dependency injection

Manual `get_it` graph in `lib/core/di/injection.dart` — explicit, compiles instantly. Registered: `SecureStorageService`, `Dio`, auth datasources, `AuthRepository`, usecases, `AuthBloc` (singleton — shared by router + screens), `AppRouter`.

To switch to `injectable`: annotate classes with `@injectable`, run `build_runner`, replace the body with `getIt = await InjectableInit()`.

---

## 📐 Platform notes

- **Android** — `minSdk`/`targetSdk`/`compileSdk` follow Flutter defaults (namespace `com.lukaskris.flutter_template`). Edge-to-edge ready. Pretty logger disabled in release.
- **iOS** — modern deployment target; Keychain-backed secure storage (`KeychainAccessibility.first_unlock`). No unneeded permissions declared.

---

## ✅ Quality gates

```bash
dart format --set-exit-if-changed .
dart analyze --fatal-infos
flutter test
```

---

## 🗺️ Roadmap / intentionally stubbed

- Real `/auth/login` backend endpoint (mock today).
- Image caching (`cached_network_image`) — no remote images yet.
- Global `ThemeCubit` / `LocaleCubit` / `ConnectivityCubit` — hooks ready, not implemented.
- Home data layer — home is static UI; add `data/ domain/` when a feed exists.

Find a `// ponytail:` comment wherever a deliberate simplification was made (name + upgrade path).

---

## 📄 License

MIT — see [LICENSE](LICENSE).
