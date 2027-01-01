# PROGRESS

## Overview
Premium dark, animated, single-page Flutter Web portfolio for Siddhant Vedpathak.
Title: Software Engineer | Flutter & Mobile/Web Engineering.

## Status
- [x] Phase 0: repository inspection and plan
- [x] Phase 1: foundation and design system (CI green; not yet checked visually)
- [x] Phase 2: hero and navigation (on `phase-2-hero`)
- [x] Phase 3: about and experience (on `phase-3-about-experience`)
- [x] Phase 4: projects and skills (on `phase-4-projects-skills`)
- [ ] Phase 5: achievements, education, contact, footer
- [ ] Phase 6: motion polish, responsiveness, accessibility, deployment readiness

Work one phase at a time. Never start the next one without approval.

## Inspection

### This repo (`MrBooring/portfolio`)
- Untouched `flutter create` counter app. Platforms: Android, iOS, Linux, macOS, Web, Windows.
- Stable channel, revision `fd84ba6d`. Dart `^3.14.4`, Flutter `>=3.47.0`.
- Imports Material from `package:material_ui` (standalone), not `package:flutter/material.dart`.
  All new code and dependencies must be compatible: the two sets of types do not mix.
- `.idea/` and `portfolio.iml` are committed; left as they are.
- CI: `.github/workflows/ci.yml`. No deployment configuration (owner will deploy later).

### Old site (`MrBooring/mrbooring.github.io`)
- `source` branch: Flutter app. `main` branch: built output served by GitHub Pages at the root (`/`).
- Predates null-safety-era SDK constraints and uses `dart:html`. Do not port the code.
- Reusable: social SVG icons, LinkedIn URL, GitHub URL (`https://github.com/MrBooring`).
- It registers a service worker: on cut-over, verify returning visitors get the new build.

## Architecture

```
lib/
  main.dart
  app/            app.dart, portfolio_page.dart
  core/
    theme/        app_theme, app_colors, app_text_styles, app_spacing,
                  app_breakpoints, app_decorations, app_motion
    layout/       responsive.dart, section_container.dart
    motion/       reveal_on_scroll, staggered_group, reduced_motion
    widgets/      app_button, tech_chip, glow_card, section_header, social_link
    utils/        link_opener, clipboard
  data/
    models/       experience, project, skill_category, achievement
    portfolio_content.dart     (all copy and links)
  features/       navigation, hero, about, experience, projects,
                  skills, achievements, education, contact, footer
assets/           fonts, icons, images
```

Decisions:
- `ThemeData` + `TextTheme` are the main styling source; custom tokens via `ThemeExtension`.
- Durations and curves live in `app_motion.dart` only.
- No state management package; local widget state and notifiers are enough.
- Breakpoints: mobile < 600, tablet 600-1023, desktop >= 1024.
- Reduced motion: honour `MediaQuery.disableAnimations`; also check the browser's
  `prefers-reduced-motion` setting in Phase 6.

Packages: `material_ui` (present), `url_launcher`, `flutter_svg`. Remove `cupertino_icons`
if unused. No `flutter_animate` or `google_fonts` (bundle font files instead).

## Design direction (proposed)
- Background near-black `#0B0D10`, layered surfaces, thin borders, one cyan accent.
- Space Grotesk (headings), Inter (body), JetBrains Mono (labels).
- Hero visual: layered View / ViewModel / Model stack drawn with `CustomPainter`,
  with data pulses moving between layers. Static and simpler on mobile.

## Content rules
- Timeline: Mphasis, Kranti Dynamics (both roles). Pisyst India, Full Stack Developer
  Intern, Aug 2022 - Mar 2024 is included (confirmed by owner).
- No "10+ applications" claim (unsupported).
- Only Hemo QR is named for India G20 MedTech Expo 2023.
- Oil Edge is an MVP bidding and distribution platform; do not imply a launch.
- Client Portal: no client names, screenshots or internal details. Describe the kind of
  work and approximate figures (owner decision).
- No phone number, age or home address on the site.

## Verification
The Claude session cannot download the Flutter SDK or pub packages (network policy).
A GitHub Actions workflow runs `flutter analyze`, `flutter test` and
`flutter build web`. A phase is complete only when it passes.
CI build artifacts cannot be downloaded from the session either.

## Known issues
- Contact shows a heading only until Phase 5.
- `pubspec.lock` does not yet list `url_launcher`: run `flutter pub get` locally and
  commit the lock file.
- Hemo QR, PayTrakz and Client Portal use drawn artwork, not screenshots. To add screens,
  put them in `assets/images/projects/` and list them in `lib/data/project_content.dart`.
- The Oil Edge profile screen is not used (placeholder photo of a real person); one line
  is blanked on the bid screen.
- Owner to confirm their role on PrePapQR and Oil Edge feature wording.
- Subtle parallax is not built yet (Phase 6).

## Phase 5 inputs
- Open-source contribution: https://github.com/AOSSIE-Org/Resonate/pull/297 (merged,
  theming fixes for light and dark mode).

## Next steps (approved by owner, not built yet)
Start from `phase-4-projects-skills` on a new branch. Build before Phase 5.

1. Experience as a one-screen signal pipeline: four nodes (oldest to newest) on a curved
   wire, moving pulses, rotating ring on the selected node, auto-advance, click to select.
   Selected role's full details appear below. Replaces the long timeline.
2. Projects as a particle-morph showcase: about 2,000 particles (about 1,000 on phones)
   form a symbol per project (Hemo QR pulse line, PayTrakz bars, Oil Edge oil drop,
   Client Portal shield), rotate gently and scatter from the pointer. Project tabs,
   auto-advance, details and screenshots beside it; Oil Edge screens emerge from the
   particles. Use `CustomPainter` with `drawRawPoints`; test on a real phone.
   Smaller projects ("More work") stay reachable in a compact strip or grid.
3. Both: animate only while on screen, respect reduced motion, simpler on phones,
   no scrolling inside boxes.

Later, same motion style (suggested, not yet approved): About as instrument dials,
Skills as a rotating constellation, Achievements 1100ms vs 120ms replay, Contact signal
pulse into the email address. Then Phase 5 and Phase 6.
