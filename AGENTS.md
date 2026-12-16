# POS58 Flutter Application Guidelines

## 1. UI Framework: 100% Forui (Strict)

- **Always activate the `forui` skill** (`.agents/skills/forui/SKILL.md` and `.agents/skills/forui/references/llms-full.txt`) before creating or modifying any UI widget.
- **Follow `.agents/rules/forui-components.md` strictly**:
  - Use **Forui components** (`FScaffold`, `FHeader`, `FSidebar`, `FSidebarGroup`, `FSidebarItem`, `FButton`, `FTextField`/`FTextFormField`, `FCard`, `FTile`/`FTileGroup`, `FSelect`, `FMultiSelect`, `FBadge`, `FAlert`, `showFDialog`/`FDialog`, `showFSheet`/`FSheet`, `showFToast`, `FCircularProgress`, `FDivider`, `FAvatar`, `FTabs`, and `AppIcon(HugeIcons.strokeRounded*)` via `HugeFIcon`).
  - Use **Forui responsive breakpoints** (`context.theme.breakpoints` via `AppResponsive`) and platform-aware `touch`/`desktop` theme variants: persistent `FSidebar` on desktop (`>= lg`) and `showFSheet` `FSidebar` on mobile/tablet (`< lg`).
  - Do **NOT** use raw Material widgets when a Forui equivalent exists.
- **Forui Theme-Only Rule**:
  - Leave all colors, fonts/typography, borders, radii, and icons strictly to the generated Forui theme (`lib/theme/`, preset `fobbbc`) via `context.theme.colors`, `context.theme.typography`, `context.theme.style`, and `context.theme.icons`.
  - **NEVER** hardcode `Colors.*`, `Color(0xFF...)`, or manual `TextStyle(fontFamily: ..., fontSize: ...)` in UI files.
  - Any future theme/style customization must follow Forui's official documentation (`AppColors` `ThemeExtension` in `lib/theme/colors.dart` or `dart run forui style create`).
- **User-Friendly Copywriting Rule (No Technical Jargon)**:
  - All visible UI text (labels, titles, hints, badges, dialogs, toasts, errors) must use clear, natural Indonesian for end users.
  - **NEVER** show programming/system logic terms (`Sanctum`, `Token`, `API`, `Granular`, `29 Permissions`, `6 Role`, `local storage`, raw `snake_case` statuses, etc.) in the UI. Always format backend status values into human-readable Indonesian labels.

## 2. Core Tech Stack

- **Routing**: `go_router` (`lib/core/router/app_router.dart`) with `refreshListenable` auth/role/permission guards and `ShellRoute` using responsive Forui `FSidebar` (`AppShell`).
- **Networking**: `dio` (`lib/core/network/dio_client.dart`) with `AuthInterceptor` attaching `Authorization: Bearer <token>` and `Accept: application/json`, and handling `401` by clearing local storage and redirecting to `/login`.
- **Authentication & Local Storage**: Laravel Sanctum Bearer token stored securely in local storage (`TokenStorageService` backed by `flutter_secure_storage`).
- **Models & Serialization**: `freezed` + `json_serializable` (`lib/data/models/`). Regenerate with `dart run build_runner build --delete-conflicting-outputs`.
- **State Management & Architecture**: Clean Architecture / MVVM + Repository Pattern (`ChangeNotifier` ViewModels + `ListenableBuilder` Views + `AppDependencies` container).

## 3. Directory Structure

```text
lib/
├── core/
│   ├── auth/         # RBAC (6 AppRole & 29 AppPermission matching Laravel RoleSeeder)
│   ├── config/       # ApiConfig (baseUrl, timeouts, endpoints)
│   ├── di/           # AppDependencies
│   ├── network/      # DioClient, AuthInterceptor, ApiException, PaginatedResponse
│   ├── router/       # AppRouter, AppRoutes
│   ├── storage/      # TokenStorageService (Sanctum local storage)
│   └── utils/        # Formatters (Rupiah, Date)
├── data/
│   ├── models/       # Freezed DTOs / Domain Models
│   ├── services/     # Dio API Services
│   └── repositories/ # Repositories
├── theme/            # Generated Forui Theme (preset fobbbc)
└── ui/
    ├── core/         # Shared Forui components (AppShell, StateWidgets, ConfirmDialog)
    └── features/     # Feature-first MVVM (view_models/ + views/)
```

## 4. Backend Contract (`sembako_58grup`)

- Backend API lives in `d:\Windows App\Laravel\My Project\58grup\sembako_58grup`.
- Roles: `Owner`, `Kasir`, `Sales`, `Admin`, `Pelanggan`, `Driver`.
- Granular permissions: 29 permissions matching `RoleSeeder.php` (Owner has all permissions; non-Owner users receive per-user permissions).
- POS Kasir supports both `kasir` and `sales` transaction modes and both `cabang_id` and `gudang_id` stock locations with tiered units (`kecil`, `menengah`, `besar`).

## 5. Verification Before Finishing Any Change

1. Run `dart run build_runner build --delete-conflicting-outputs` whenever Freezed/JSON models change.
2. Run `flutter analyze` and fix all warnings/errors.
3. Run `flutter test` and ensure all tests pass.
