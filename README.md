# Komandor Start (Worker App)

Мобильное Flutter-приложение Komandor Start для исполнителей, работающих в платформе Komandor Start. Приложение предназначено для использования исполнителем в рамках рабочего процесса платформы на iOS и Android.


|             |                                                                              |
| ----------- | ---------------------------------------------------------------------------- |
| Пакет       | `komandor_start`                                                            |
| Архитектура | Feature-Sliced Design (`app` → `pages` → `features` → `entities` → `shared`) |
| Flavors     | `dev` / `staging` / `prod`                                                   |
| Auth        | Keycloak ROPC                            |
| API         | OpenAPI → Dio / Retrofit (`swagger_parser`)                                  |




## Стек

- Flutter 3.10+, Dart SDK `^3.10.7`
- Riverpod + codegen
- go_router
- slang (JSON i18n)
- Dio + Retrofit + `dio_cache_interceptor`
- Talker (логи / Dio logger)
- Firebase (Analytics / Crashlytics / Messaging) с soft-fail init
- Amplitude stub через analytics-фасад
- Lefthook (pre-commit / pre-push)



## Требования

- **Flutter** SDK (совместимый с `environment.sdk` в `pubspec.yaml`)
- **Xcode** + CocoaPods (iOS)
- **Android Studio** / Android SDK (Android)
- **bash** (скрипты в `scripts/`)
- **Lefthook** — git hooks (см. ниже; без `lefthook install` хуки не работают)



## Установка

Из корня репозитория:

```bash
flutter pub get
./scripts/fetch_swagger.sh   # опционально: обновить OpenAPI
./scripts/codegen.sh         # обязательно: slang → swagger_parser → build_runner

# Git hooks (рекомендуется после clone)
brew install lefthook        # или: npm install -g @evilmartians/lefthook
lefthook install             # один раз на машину/клон — создаёт .git/hooks/*
```

Сгенерированный код (`*.g.dart`, `lib/shared/api/generated/`) **не коммитится** — после clone всегда нужен `./scripts/codegen.sh`.

`lefthook.yml` в репозитории — только **конфиг**. Пока не выполнен `lefthook install`, pre-commit/pre-push **не запускаются** (коммиты проходят без проверок).

Проверка: `ls .git/hooks/pre-commit` и `lefthook run pre-commit`.

Подставьте реальные Firebase-конфиги вместо плейсхолдеров:

- `ios/flavors/<flavor>/GoogleService-Info.plist`
- `ios/Runner/GoogleService-Info.plist`
- `android/app/src/<flavor>/google-services.json`



## Переменные окружения

Конфиги лежат в `env/*.json` и передаются через `--dart-define-from-file`:


| Файл               | Flavor    |
| ------------------ | --------- |
| `env/dev.json`     | `dev`     |
| `env/staging.json` | `staging` |
| `env/prod.json`    | `prod`    |



| Ключ                    | Описание                                          |
| ----------------------- | ------------------------------------------------- |
| `FLAVOR`                | `dev` / `staging` / `prod`                        |
| `API_BASE_URL`          | Базовый URL API                                   |
| `KEYCLOAK_AUTH_URL`     | Authority (`…/realms/KomandorStart`)              |
| `KEYCLOAK_CLIENT_ID`    | `KomandorStart.MobileClient`                      |
| `KEYCLOAK_SCOPE`        | `openid` (в ROPC body не отправляется)            |
| `KEYCLOAK_REDIRECT_URL` | Redirect URI (для будущего auth-code / deep link) |
| `STORE_URL`             | URL стора для force-update                        |
| `ENABLE_FIREBASE`       | Включить Firebase bootstrap                       |
| `ENABLE_ANALYTICS`      | Включить analytics-фасад                          |
| `ENABLE_CRASHLYTICS`    | Crashlytics                                       |
| `ENABLE_AMPLITUDE`      | Amplitude (stub, пока выключен)                   |
| `AMPLITUDE_API_KEY`     | Ключ Amplitude                                    |
| `APP_DISPLAY_NAME`      | Display name приложения                           |


Token endpoint собирается как `{KEYCLOAK_AUTH_URL}/protocol/openid-connect/token`.

## Запуск

Те же flavors на iOS и Android (`dev` / `staging` / `prod`):

```bash
# device / emulator (iOS или Android)
flutter run --flavor dev -t lib/main_dev.dart --dart-define-from-file=env/dev.json
flutter run --flavor staging -t lib/main_staging.dart --dart-define-from-file=env/staging.json
flutter run --flavor prod -t lib/main_prod.dart --dart-define-from-file=env/prod.json
```

Entrypoints: `lib/main_dev.dart` | `lib/main_staging.dart` | `lib/main_prod.dart`.

Launch-конфиги Cursor / VS Code: `.vscode/launch.json`.

### Android applicationId

| Flavor    | applicationId                         | Display name     |
| --------- | ------------------------------------- | ---------------- |
| `dev`     | `com.example.komandor.start.dev`     | Командор.Старт Dev      |
| `staging` | `com.example.komandor.start.staging` | Командор.Старт Staging  |
| `prod`    | `com.example.komandor.start`         | Командор.Старт  |

Firebase Android: `android/app/src/<flavor>/google-services.json` (сейчас плейсхолдеры).

## Сборка

### iOS (IPA)

```bash
flutter build ipa \
  --flavor prod \
  -t lib/main_prod.dart \
  --dart-define-from-file=env/prod.json
```

Аналогично для `staging` / `dev`.

### Android (APK / AAB)

```bash
# AAB (Play Store)
flutter build appbundle \
  --flavor prod \
  -t lib/main_prod.dart \
  --dart-define-from-file=env/prod.json

# APK (debug / внутренние раздачи)
flutter build apk \
  --flavor dev \
  -t lib/main_dev.dart \
  --dart-define-from-file=env/dev.json

# хелпер
./scripts/build_android.sh prod release   # → appbundle
./scripts/build_android.sh dev debug      # → apk
```

Версия берётся из `pubspec.yaml` (`version: 1.0.0+1` → versionName / versionCode).

## Codegen

```bash
./scripts/codegen.sh
# 1) dart run slang
# 2) dart run swagger_parser
# 3) dart run build_runner build --delete-conflicting-outputs
```

OpenAPI-источник: `scripts/fetch_swagger.sh` → `lib/shared/api/openapi/` (в git). Клиент и модели — `lib/shared/api/generated/` (только локально, в `.gitignore`).

## Архитектура и флоу

Слои FSD: `lib/app`, `lib/pages`, `lib/features`, `lib/entities`, `lib/shared`.

Стартовый флоу:

`splash` / force-update / maintenance → `login` → `signup` (mock UI) → `onboarding` (3 слайда) → `home`

App gate (mock): флаги в `MockAppConfigRepository` / `app_config_providers.dart`:

- `minAppVersion` — экран force-update
- `isServiceAvailable` — экран maintenance



## Тесты и качество

```bash
flutter analyze
flutter test
flutter test test/architecture/fsd_import_test.dart
```

Покрыто: FSD-импорты, Keycloak refresh interceptor, app gate, ApiErrorMapper, Flavor.

### Git hooks (Lefthook)

Конфиг: `lefthook.yml`. Активация — после clone на каждой машине:

```bash
brew install lefthook
# альтернатива: npm install -g @evilmartians/lefthook

lefthook install   # пишет .git/hooks/pre-commit и pre-push
```

Что запускается:

- **pre-commit:** `dart format`, `flutter analyze`, FSD-тест, `flutter test`
- **pre-push:** `flutter test`

Обход (только если осознанно): `LEFTHOOK=0 git commit …`

## CI / CD для DevOps (деплой в сторы)

Цель: один пайп собирает **signed** артефакты и заливает в TestFlight / Play Internal → promote в Production.

### Базовые команды (из корня, после `flutter pub get`)


| Окружение | Команда сборки iOS                                                                                     | Артефакт              |
| --------- | ------------------------------------------------------------------------------------------------------ | --------------------- |
| `prod`    | `flutter build ipa --flavor prod -t lib/main_prod.dart --dart-define-from-file=env/prod.json`          | `build/ios/ipa/*.ipa` |
| `staging` | `flutter build ipa --flavor staging -t lib/main_staging.dart --dart-define-from-file=env/staging.json` | `build/ios/ipa/*.ipa` |
| `dev`     | `flutter build ipa --flavor dev -t lib/main_dev.dart --dart-define-from-file=env/dev.json`             | `build/ios/ipa/*.ipa` |

| Окружение | Команда сборки Android                                                                                      | Артефакт                         |
| --------- | ----------------------------------------------------------------------------------------------------------- | -------------------------------- |
| `prod`    | `flutter build appbundle --flavor prod -t lib/main_prod.dart --dart-define-from-file=env/prod.json`         | `build/app/outputs/bundle/prodRelease/*.aab` |
| `staging` | `flutter build appbundle --flavor staging -t lib/main_staging.dart --dart-define-from-file=env/staging.json` | `build/app/outputs/bundle/stagingRelease/*.aab` |
| `dev`     | `flutter build apk --flavor dev -t lib/main_dev.dart --dart-define-from-file=env/dev.json`                  | `build/app/outputs/flutter-apk/*.apk` |


Перед build в CI:

```bash
flutter pub get
./scripts/codegen.sh   # нужна актуализация
flutter analyze
flutter test
```



### Что должен подготовить фронт / команда для DevOps

1. **Контракт сборки** — команды выше + точная версия Flutter SDK.
2. **Идентичность приложения** — финальные Bundle ID / `applicationId` (сейчас плейсхолдеры `com.example.`*).
3. **Секреты (не в git):** Apple API Key (`.p8`), provisioning / signing, Android keystore, Play Service Account, Firebase-конфиги per flavor.
4. **Env** — актуальные `env/prod.json` / `env/staging.json` (API, Keycloak); секреты — через CI variables при необходимости.
5. **Store listing** — иконки, скриншоты, privacy policy, Data safety / Nutrition Labels.



### Важно

- Flavors `dev` / `staging` / `prod` есть и на iOS, и на Android.
- Release-подпись Android пока на debug (см. `android/app/build.gradle.kts`) — для Play Store нужна CI signing (`key.properties` + keystore, не в git).
- `env/*.json` читаются на этапе **сборки** (`dart-define-from-file`), не в runtime assets.
- Firebase: `ios/flavors/<flavor>/GoogleService-Info.plist` и `android/app/src/<flavor>/google-services.json`.



## Структура репозитория

```text
lib/
  app/           # bootstrap, router, DI, Firebase
  pages/         # экраны (splash, login, onboarding, home, …)
  features/      # auth, app_config, analytics, push
  entities/      # доменные сущности (пока заготовка)
  shared/        # config, api, i18n, ui, storage, logging
env/             # dart-define JSON по flavors
assets/i18n/     # slang JSON
scripts/         # codegen, fetch_swagger, build_android
ios/flavors/     # GoogleService-Info per flavor
android/app/src/ # dev|staging|prod google-services.json
```



## Полезные команды

```bash
flutter pub get
./scripts/fetch_swagger.sh
./scripts/codegen.sh
flutter run --flavor dev -t lib/main_dev.dart --dart-define-from-file=env/dev.json
flutter build ipa --flavor prod -t lib/main_prod.dart --dart-define-from-file=env/prod.json
./scripts/build_android.sh prod release
flutter test
lefthook install
```



## Deferred

- Android release signing / Play upload pipeline
- Persistent HTTP cache (сейчас `MemCacheStore` in-memory)
- Certificate pinning, App Check, deep links
- CI pipeline (Azure / GitHub Actions) под команды из раздела DevOps

