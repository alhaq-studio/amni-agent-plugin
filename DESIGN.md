# Amni Ecosystem Design System (`DESIGN.md`)

Canonical visual, typographic, icon, and interaction contract for the **Amni Product Family** (`AmniShield`, `AmniQuest`, `AmniGaze`, `AmniHaze`, `AmniShield-Desktop`, `AmniShield-Extension`, and `AmniShield-site`).

> This document is the single source of truth for Amni brand consistency. Product repositories implement these exact tokens natively (Compose, XML, Flutter, CSS/Tailwind) without duplicating conflicting palettes or defaults. All design tokens and assets in this document are original to the Amni project.

---

## 1. Design Principles

1. **Calm & Restrained**: Interfaces should reduce visual noise and cognitive load. Hierarchy comes from clear typography and tonal surface steps rather than shadows, gradients, or glowing effects.
2. **Flat-First Surfaces**: Default card and container elevation is `0dp`. Depth is conveyed through the Material 3 surface container ladder (`surfaceContainerLowest` through `surfaceContainerHighest`).
3. **Zero-Emoji Policy**: Never use UTF-8 emojis anywhere in UI layouts, strings, comments, logs, or commits. Use vector icons (Material Symbols / Vector Drawables on Android, Lucide React / inline SVG on Web) with explicit `contentDescription` / `aria-label`.
4. **System-First Defaults**: First launch always respects the device light/dark mode using the canonical **Amni Emerald** pair so switching between system light and dark preserves brand identity.
5. **Preserve User Choice Where Appropriate**: Brand defaults and core chrome stay locked to this contract, while power-user customization surfaces (especially AmniQuest's launcher skins, widgets, and layouts) remain freely customizable once a user selects them.

---

## 2. Canonical Color Palette Pair

### A. Amni Emerald Light (Ecosystem Light Default)

| M3 Role | Hex | Usage |
| :--- | :--- | :--- |
| `primary` | `#22604E` | Primary CTAs, active tabs, selected chips, key progress marks |
| `onPrimary` | `#FFFFFF` | Text/icons on `primary` |
| `primaryContainer` | `#C7E8DC` | Tonal highlights, active badges, soft banners |
| `onPrimaryContainer` | `#042018` | Text/icons on `primaryContainer` |
| `secondary` | `#4C635A` | Supporting actions and secondary state indicators |
| `onSecondary` | `#FFFFFF` | Text/icons on `secondary` |
| `secondaryContainer` | `#CEE8DC` | Secondary chips, tonal pills |
| `onSecondaryContainer` | `#092018` | Text/icons on `secondaryContainer` |
| `tertiary` | `#3B646F` | Quiet informational accents (insights, metrics) |
| `onTertiary` | `#FFFFFF` | Text/icons on `tertiary` |
| `tertiaryContainer` | `#BFE9F6` | Soft info container |
| `onTertiaryContainer` | `#001F26` | Text/icons on `tertiaryContainer` |
| `background` | `#F3F1EB` | App canvas (warm parchment) |
| `onBackground` | `#161D1A` | Primary ink on canvas |
| `surface` | `#F9F7F2` | Base surface / top bar / modal base |
| `onSurface` | `#161D1A` | Primary ink on surfaces |
| `surfaceVariant` | `#DBE5DF` | Muted controls and disabled surfaces |
| `onSurfaceVariant` | `#3F4944` | Secondary/muted text, metadata, captions |
| `surfaceContainerLowest` | `#FFFFFF` | High-contrast inset cards on parchment |
| `surfaceContainerLow` | `#F3F0E9` | Subtle grouped areas |
| `surfaceContainer` | `#EDE9E2` | Default section cards and list rows |
| `surfaceContainerHigh` | `#E7E3DC` | Interactive containers and dialogs |
| `surfaceContainerHighest` | `#E1DDD6` | Highest tonal step (chips, tracks) |
| `outline` | `#6F7974` | Strong input/control outlines |
| `outlineVariant` | `#BFC9C3` | Hairline dividers and subtle borders |
| `error` | `#BA1A1A` | Destructive actions and validation errors |
| `onError` | `#FFFFFF` | Text/icons on `error` |
| `errorContainer` | `#FFDAD6` | Soft error banner |
| `onErrorContainer` | `#410002` | Text/icons on `errorContainer` |

### B. Amni Emerald Dark (Ecosystem Dark Default)

| M3 Role | Hex | Usage |
| :--- | :--- | :--- |
| `primary` | `#8ED5BC` | Primary CTAs, active tabs, selected chips |
| `onPrimary` | `#04382A` | Text/icons on `primary` |
| `primaryContainer` | `#0F4B3B` | Tonal highlights, active badges |
| `onPrimaryContainer` | `#C7E8DC` | Text/icons on `primaryContainer` |
| `secondary` | `#B3CCC0` | Supporting actions |
| `onSecondary` | `#1E352C` | Text/icons on `secondary` |
| `secondaryContainer` | `#354C42` | Secondary chips, tonal pills |
| `onSecondaryContainer` | `#CEE8DC` | Text/icons on `secondaryContainer` |
| `tertiary` | `#A2CDD9` | Quiet informational accents |
| `onTertiary` | `#023640` | Text/icons on `tertiary` |
| `tertiaryContainer` | `#214D57` | Soft info container |
| `onTertiaryContainer` | `#BFE9F6` | Text/icons on `tertiaryContainer` |
| `background` | `#0F1412` | Deep forest-obsidian canvas |
| `onBackground` | `#E0E6E2` | Primary ink on canvas |
| `surface` | `#131916` | Base surface / top bar |
| `onSurface` | `#E0E6E2` | Primary ink on surfaces |
| `surfaceVariant` | `#28312D` | Muted controls and disabled surfaces |
| `onSurfaceVariant` | `#BFC9C3` | Secondary/muted text |
| `surfaceContainerLowest` | `#0A0F0D` | Recessed wells |
| `surfaceContainerLow` | `#171E1B` | Subtle grouped areas |
| `surfaceContainer` | `#1B2320` | Default section cards and list rows |
| `surfaceContainerHigh` | `#222B27` | Dialogs, sheets, hovered surfaces |
| `surfaceContainerHighest` | `#2B3531` | Highest tonal step (chips, tracks) |
| `outline` | `#89948E` | Strong input/control outlines |
| `outlineVariant` | `#3F4944` | Hairline dividers and dark-mode card separation |
| `error` | `#FFB4AB` | Destructive actions and validation errors |
| `onError` | `#690005` | Text/icons on `error` |
| `errorContainer` | `#93000A` | Soft error banner |
| `onErrorContainer` | `#FFDAD6` | Text/icons on `errorContainer` |

### C. XML Cold-Start Parity Rule
Every Android app must mirror the canonical `background`, `surface`, `primary`, `onPrimary`, `primaryContainer`, and `onSurface` colors in both `res/values/colors.xml` and `res/values-night/colors.xml` (and bind `android:windowBackground` in `res/values/themes.xml` and `res/values-night/themes.xml`) so cold-start splash frames never flash white, amber, or purple.

### D. Optional Secondary Palettes (Opt-In Only)
- **AmniShield**: `Sunset Glow` (light), `Cosmic Night` (dark violet, optional), `Founder Obsidian` (supporter/founder prestige dark). None of these may override `SYSTEM_DEFAULT`.
- **AmniQuest**: All 14 legacy/custom launcher skins (`Paper Light`, `Pitch Black`, `Obsidian Bento`, `Mint Focus`, `Emerald Glass`, `Warm Editorial`, `Midnight Glow`, `Brutalist Grid`, `Bonsai`, `Cherry Blossoms`, `Hacker`, `Cyberpunk`, `Nordic Frost`, `Solarized Sunset`) remain supported as user-equipped skins.

---

## 3. Typography Contract

- **Primary UI Font Family**: `Inter` across all platforms.
- **Required Bundled Weights** (no synthetic aliasing):
  - `Regular` (400) — body text, descriptions, inputs
  - `Medium` (500) — labels, chips, secondary titles, list metadata
  - `SemiBold` (600) — headlines, screen titles, primary buttons
  - `Bold` (700) — rare emphasis only (avoid `Black` / 900 in core UI chrome)
- **Optional Monospace Accent**: `JetBrains Mono` permitted strictly for clocks, timers, verification codes, diagnostic logs, and numeric counters with tabular numerals (`fontFeatureSettings = "tnum"`).
- **Scale & Usage**: Follow the Material 3 type ramp (`headlineMedium`/`headlineSmall` for screen titles, `titleMedium` for row titles, `bodyMedium` for descriptions, `labelLarge` for buttons, `labelSmall` for badges). Avoid hardcoded `sp` overrides outside the theme ramp.

---

## 4. Geometry, Elevation & Component Tokens (`AmniTokens`)

| Token | Value | Notes |
| :--- | :--- | :--- |
| `ScreenHorizontalPadding` | `16dp` | Consistent outer gutter |
| `SectionSpacing` | `12dp` | Gap between section cards |
| `CardRadius` | `14dp` (single) / `16dp` (section) | Unified rounded language |
| `ButtonRadius` | `12dp` | Filled and outlined buttons |
| `ChipRadius` | `10dp` | Filter and status chips |
| `BadgeRadius` | `6dp` | Compact status pills |
| `DialogRadius` / `SheetRadius` | `24dp` | Modals and bottom sheets |
| `ButtonMinHeight` / `MinTouchTarget` | `48dp` | Accessibility floor |
| Default Elevation | `0dp` | Flat-first; use surface container steps |
| Card Border | None on light tonal cards; `1dp` `outlineVariant @ 0.45f` only when dark separation or outlined style requires it | Never mix heavy drop shadows and thick borders |

Preferred shared Compose primitives: `AmniTopBar`, `AmniSectionCard`, `AmniPrimaryButton`, `AmniSecondaryButton`, `AmniFilterChip`, `AmniBadge`, `AmniDialogSurface`, `AmniBottomSheet`, `AmniListItem`, `AmniIconButton`, `AmniEmptyState`.

---

## 5. App Icon Family Specification

- **Format**: 100% vector adaptive icons (`mipmap-anydpi-v26/ic_launcher*.xml` pointing to `res/drawable/` vector XMLs — never raster `.webp` inside adaptive XML layers).
- **Viewport & Safe Zone**: `108x108` viewport with all artwork inside the `66dp` safe zone (`21..87`).
- **Background Layer**: Deep emerald flat surface (`#0B1612` or `#004D40`).
- **Shared Silhouette**: Rounded shield-arch outline, `3.5dp` stroke width, round line cap and join.
- **Monochrome Layer**: Exact matching silhouette in single-color `#FFFFFF` for Android 13+ themed icons and small notification icons.
- **Per-Product Center Glyph**:
  - **AmniShield**: Shield-arch + protection core mark
  - **AmniQuest**: Shield-diamond + sprout mark
  - **AmniGaze / AmniHaze**: Shield-arch + soft lens/blur ring

---

## 6. Copy & Tone Rules

- Short, concrete sentences aimed at a nontechnical reader.
- Calm, supportive tone: never use guilt, shame, fear, or combative slogans.
- Zero UTF-8 emojis in UI copy, logs, comments, or commit messages.
- Avoid em dashes and en dashes in displayed UI strings; prefer simple periods or commas.
- Do not add decorative taglines to utility controls or settings screens.

---

## 7. Customization Boundary (AmniShield vs. AmniQuest)

| Layer | AmniShield | AmniQuest |
| :--- | :--- | :--- |
| **Locked Brand Layer** | First-run `SYSTEM_DEFAULT` (`Amni Emerald Light/Dark`), onboarding, permission disclosures, Settings chrome, launcher icon, `Inter` ramp, `AmniTokens` geometry, XML cold-start colors. | First-run `Amni Emerald` (`Light/Dark` auto-following system), reset-to-default target, onboarding, Terms/Privacy, Settings, Account, Community Hub, Paywall/Licensing, Diagnostics, launcher icon, `Inter` ramp (no `FontWeight.Black`), `AmniDesignSystem` components, XML cold-start colors. |
| **User-Controlled Layer** | Optional Settings palette switcher (`Emerald Calm`, `Emerald Dark`, `Sunset Glow`, `Cosmic Night`, `Founder Obsidian`). | Launcher home screen, App Drawer, Widgets, and Store continue honoring `LocalCustomTheme` for all 14 custom/animated skins, `themeData`, `ClockFontPacks`, `HomeIconPacks`, `layoutPacks`, wallpapers, `"Custom Photo"`, and visibility/sizing toggles. |

---

## 8. Repository Anchors & Verification

| Repo | Canonical Theme Anchors | Verification |
| :--- | :--- | :--- |
| **AmniShield** (`/mnt/data/Dev/amnishield-cloud-sync`) | `ui/theme/Color.kt`, `ui/theme/Theme.kt`, `ui/theme/Type.kt`, `utils/ThemeUtils.kt`, `res/values/colors.xml`, `res/values-night/colors.xml`, `res/values/themes.xml` | `compileFdroidDebugKotlin`, unit tests, release `lintVital` |
| **AmniQuest** (`/mnt/data/Dev/amniquest`) | `data/.../CustomizationInfo.kt` (`DefaultUnlockedAssets`), `CustomizeItems.kt` (`resolveThemeOrDefault`), `app/theme/customThemes/AmniEmeraldTheme.kt`, `app/theme/Theme.kt`, `res/values*/colors.xml`, `res/values*/themes.xml` | `ThemeColorSchemeCompletenessTest` (asserts all themes + exact canonical Emerald Light & Dark hex parity) |
| **AmniShield-site / Extension / Desktop** | Map CSS custom properties / Flutter `ColorScheme` directly from Section 2 tables | Visual check in both light and dark modes |
