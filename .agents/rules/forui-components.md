---
description: Strict rules enforcing 100% Forui UI components and Forui Theme-Only colors, typography/fonts, icons, and styles across the POS58 Flutter app.
---

# Forui UI & Theme-Only Rules

## 1. Mandatory Forui Components

Every interactive or visual UI component MUST use **Forui** (`package:forui/forui.dart`) following `.agents/skills/forui/SKILL.md` and `.agents/skills/forui/references/llms-full.txt`.

| UI Element | REQUIRED (Forui) | FORBIDDEN (Raw Material) |
| :--- | :--- | :--- |
| Page Scaffold | `FScaffold` | `Scaffold` |
| Page Header / AppBar | `FHeader`, `FHeader.nested`, `FHeaderAction` | `AppBar`, `SliverAppBar` |
| Sidebar Navigation | `FSidebar`, `FSidebarGroup`, `FSidebarItem` (+ `showFSheet` on mobile/tablet) | `Drawer`, `NavigationRail`, `BottomNavigationBar`, `NavigationBar` |
| Buttons | `FButton`, `FButton.icon`, `FTappable` | `ElevatedButton`, `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton`, `FloatingActionButton` |
| Text Inputs | `FTextField`, `FTextFormField`, `FTextField.email`, `FTextField.password` | `TextField`, `TextFormField` |
| Cards & Containers | `FCard`, `FCard.raw` | `Card` |
| Lists / Tiles | `FTile`, `FTileGroup`, `FItem`, `FItemGroup` | `ListTile` |
| Selects / Dropdowns | `FSelect`, `FMultiSelect`, `FSelectGroup`, `FSelectTileGroup` | `DropdownButton`, `DropdownMenu` |
| Checkboxes / Switches / Radios | `FCheckbox`, `FSwitch`, `FRadio` | `Checkbox`, `Switch`, `Radio` |
| Badges & Alerts | `FBadge`, `FAlert` | `Chip`, custom alert `Container`s |
| Dialogs & Sheets | `showFDialog` + `FDialog`, `showFSheet` + `FSheet` | `showDialog` + `AlertDialog`, `showModalBottomSheet` |
| Notifications / Toasts | `showFToast` / `showRawFToast` (inside `FToaster`) | `ScaffoldMessenger.of(context).showSnackBar` |
| Progress / Loading | `FCircularProgress`, `FProgress`, `FDeterminateProgress` | `CircularProgressIndicator`, `LinearProgressIndicator` |
| Tabs & Pagination | `FTabs`, `FPagination` | `TabBar` / `TabBarView` |
| Dividers & Avatars | `FDivider`, `FAvatar` | `Divider`, `CircleAvatar` |
| Date / Time Pickers | `FDateField`, `FTimeField`, `FCalendar` | `showDatePicker`, `showTimePicker` |
| Icons | `AppIcon(HugeIcons.strokeRounded*)` (`HugeFIcon` in `lib/theme/icons.dart`) | `Icons.*` (Material Icons), `FLucideIcons.*` |

**Allowed Flutter layout primitives**: `Column`, `Row`, `Stack`, `Expanded`, `Flexible`, `Padding`, `SizedBox`, `ListView`, `GridView`, `SingleChildScrollView`, `Wrap`, `Center`, `Align`, `SafeArea`, `Form`, `KeyedSubtree`, `ListenableBuilder`.

## 2. Strict Forui Theme-Only Rule (Colors, Fonts & Styles)

1. **NEVER hardcode colors** (`Colors.red`, `Colors.grey`, `Color(0xFF...)`, etc.) in widgets or views.
   - ALWAYS read colors from `context.theme.colors`:
     - `background`, `foreground`, `primary`, `primaryForeground`, `secondary`, `secondaryForeground`, `muted`, `mutedForeground`, `card`, `border`, `destructive`, `destructiveForeground`, `error`, `errorForeground`, `barrier`.
2. **NEVER hardcode fonts or manual `TextStyle` definitions** (`TextStyle(fontFamily: ..., fontSize: ..., color: ...)`).
   - ALWAYS read typography from `context.theme.typography.body.*` and `context.theme.typography.display.*`:
     - `xs3`, `xs2`, `xs`, `sm`, `md`, `lg`, `xl`, `xl2`, `xl3`, `xl4`, `xl5`, `xl6`, `xl7`, `xl8` (and `.copyWith(fontWeight: ..., color: context.theme.colors....)` only when adjusting weight/color using Forui color tokens).
3. **NEVER override Forui border radius, border width, or default styling manually** unless using `context.theme.style` or official Forui style deltas (`style: (s) => s.copyWith(...)` or `dart run forui style create`).
4. **Customizations MUST follow official Forui documentation**:
   - Color extensions -> `AppColors` `ThemeExtension` in `lib/theme/colors.dart` (see `# Adding Theme Properties`).
   - Theme preset / fonts -> `lib/theme/` (`forui.yaml`, preset `fobbbc`, see `# Customizing Themes`).
   - Widget styles -> `dart run forui style create` (see `# Customizing Widget Styles`).

## 3. User-Friendly UI Copywriting Rule (No Technical / Programming Jargon)

Every visible text in the app (titles, subtitles, labels, hints, buttons, badges, dialogs, alerts, toasts, and empty/error states) MUST be written for **end users** (cashiers, sales, drivers, admins, owners, customers) in natural, plain Indonesian:

1. **NEVER expose technical, backend, or programming terms in the UI**:
   - Forbidden examples in UI text: `Sanctum`, `Token`, `Bearer`, `API`, `Local Storage`, `Penyimpanan Lokal`, `RBAC`, `Granular`, `Permission`, `6 Role`, `29 Permissions`, `JSON`, `Dio`, `Exception`, `HTTP 401`, raw `snake_case` enum values (`belum_lunas`, `diterima_tidak_sesuai`), or raw database IDs (`#12`).
2. **ALWAYS map backend statuses/enums to human-readable Indonesian labels**:
   - `lunas` -> `Lunas`, `belum_lunas` -> `Belum Lunas`
   - `menunggu` -> `Menunggu Verifikasi`, `diverifikasi` -> `Terverifikasi`
   - `dikirim` -> `Dikirim`, `diterima` -> `Diterima`, `diterima_tidak_sesuai` -> `Diterima (Tidak Sesuai)`
3. **Keep copy short, clear, and action-oriented**:
   - Use familiar everyday terms: `Kata Sandi`, `Nama Pengguna`, `Peran Pengguna`, `Izin Akses Menu`, `Kelola Akun Pengguna`, `Bayar`, `Selesaikan Transaksi`, `Keluar`.
