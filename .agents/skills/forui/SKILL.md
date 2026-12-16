---
name: forui
description: >-
  Official Forui v0.28 Flutter UI library documentation and widget reference
  (sourced from https://forui.dev/docs/llms-full.txt). Always activate this skill
  when creating, styling, or modifying any UI widget, layout, form, dialog, sheet,
  toast, navigation bar, header, theme, or icon in this Flutter project.
---

# Forui Flutter UI Skill (v0.28+)

This project uses **Forui** (`forui: ^0.28.1`, `forui_cli: ^0.28.0`) initialized with preset **`fobbbc`** (`lib/theme/`).
The complete upstream documentation (`https://forui.dev/docs/llms-full.txt`) is stored locally in:
- [references/llms-full.txt](./references/llms-full.txt)

## How to Use This Skill (Progressive Disclosure)

1. **Never guess Forui v0.28 widget constructors or parameter names.** Forui v0.28 uses:
   - **Controls** (`control: .lifted(...)` or `control: .managed(...)`) instead of raw controllers for stateful widgets (`FPopover`, `FSelect`, `FTextField`, `FTabs`, `FCheckbox`, `FSwitch`, `FRadio`, `FDateField`, etc.).
   - **Dart 3.14 dot-shorthands** (e.g. `control: .managed(...)`, `style: .outline()`, `brightness: .light`).
   - **Theme tokens** via `context.theme.colors`, `context.theme.typography`, `context.theme.style`, and `context.theme.icons`.
   - **Icons** via `FIcon(FLucideIcons.<iconName>)` or `context.theme.icons.<token>`.
2. Before writing any non-trivial Forui widget, search [references/llms-full.txt](./references/llms-full.txt) for its `# <Widget Name>` section (e.g. `# Select`, `# Dialog`, `# Sheet`, `# Toast`, `# Text Form Field`, `# Bottom Navigation Bar`, `# Header`, `# Button`, `# Tile Group`).

## Core Setup Pattern

```dart
MaterialApp.router(
  supportedLocales: FLocalizations.supportedLocales,
  localizationsDelegates: const [...FLocalizations.localizationsDelegates],
  theme: lightTheme.toApproximateMaterialTheme(),
  darkTheme: darkTheme.toApproximateMaterialTheme(),
  builder: (context, child) => FTheme(
    data: Theme.brightnessOf(context) == .light ? lightTheme : darkTheme,
    child: FToaster(child: FTooltipGroup(child: child!)),
  ),
  routerConfig: router,
);
```

## Theme-Only Rule

- **ALWAYS** use `context.theme.colors.*`, `context.theme.typography.*`, `context.theme.style.*`, and `context.theme.icons.*` from `lib/theme/`.
- **NEVER** hardcode `Color(0xFF...)`, `Colors.*`, or manual `TextStyle(fontFamily: ..., fontSize: ..., color: ...)`.
- If custom colors or widget styles are ever needed, follow `# Adding Theme Properties`, `# Customizing Themes`, and `# Customizing Widget Styles` in [references/llms-full.txt](./references/llms-full.txt) (using `AppColors` `ThemeExtension` in `lib/theme/colors.dart` or `dart run forui style create`).

## Full Widget & Topic Index in `references/llms-full.txt`

- **Concepts**: `# Controls`, `# Localization`, `# Responsive`, `# Themes`
- **Guides**: `# Getting Started`, `# Adding Theme Properties`, `# Creating Custom Controllers`, `# Creating Custom Deltas`, `# Customizing Icons`, `# Customizing Themes`, `# Customizing Widget Styles`, `# Using Forui À La Shadcn/ui`
- **Reference**: `# About Forui`, `# CLI`, `# Hooks`, `# Icons`, `# LLMs`
- **Data Display**: `# Accordion`, `# Avatar`, `# Badge`, `# Calendar`, `# Card`, `# Item Group`, `# Item`, `# Line Calendar`
- **Feedback**: `# Alert`, `# Circular Progress`, `# Determinate Progress`, `# Progress`
- **Form**: `# Autocomplete`, `# Button`, `# Checkbox`, `# Date Field`, `# Date Time Picker`, `# Label`, `# Multi Select`, `# OTP Field`, `# Picker`, `# Radio`, `# Select Group`, `# Select`, `# Slider`, `# Switch`, `# Text Field`, `# Text Form Field`, `# Time Field`, `# Time Picker`
- **Foundation**: `# Collapsible`, `# Focused Outline`, `# Overlay`, `# Point Portal`, `# Portal`, `# Tappable`
- **Layout**: `# Divider`, `# Resizable`, `# Scaffold`
- **Navigation**: `# Bottom Navigation Bar`, `# Breadcrumb`, `# Header`, `# Pagination`, `# Sidebar`, `# Tabs`
- **Overlay**: `# Context Menu`, `# Dialog`, `# Persistent Sheet`, `# Popover Menu`, `# Popover`, `# Sheet`, `# Toast`, `# Tooltip`
- **Tile**: `# Select Menu Tile`, `# Select Tile Group`, `# Tile Group`, `# Tile`
