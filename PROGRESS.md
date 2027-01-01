# PROGRESS

## Overview
Premium dark, animated, single-page Flutter Web portfolio for Siddhant Vedpathak.
Title: Software Engineer | Flutter & Mobile/Web Engineering.

## Status
- [x] Phase 0: repository inspection and plan
- [ ] Phase 1: foundation and design system
- [ ] Phase 2: hero and navigation
- [ ] Phase 3: about and experience
- [ ] Phase 4: projects and skills
- [ ] Phase 5: achievements, education, contact, footer
- [ ] Phase 6: motion polish, responsiveness, accessibility, deployment

Work one phase at a time. Never start the next one without approval.

## Inspection

### This repo (`MrBooring/portfolio`)
- Untouched `flutter create` counter app. Platforms: Android, iOS, Linux, macOS, Web, Windows.
- Stable channel, revision `fd84ba6d`. Dart `^3.14.4`, Flutter `>=3.47.0`.
- Imports Material from `package:material_ui` (standalone), not `package:flutter/material.dart`.
  All new code and dependencies must be compatible: the two sets of types do not mix.
- `test/widget_test.dart` is the counter test and must be replaced in Phase 1.
- `.idea/` and `portfolio.iml` are committed; remove from tracking in Phase 1.
- No CI or deployment configuration.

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
  Intern, Aug 2022 - Mar 2024 is on the resume; include once confirmed.
- No "10+ applications" claim (unsupported).
- Only Hemo QR is named for India G20 MedTech Expo 2023.
- Oil Edge is an MVP bidding and distribution platform; do not imply a launch.
- Client Portal: no client names, screenshots or internal details.
- No phone number, age or home address on the site.

## Verification
The Claude session cannot download the Flutter SDK or pub packages (network policy).
Phase 1 adds a GitHub Actions workflow running `flutter analyze`, `flutter test` and
`flutter build web`. A phase is complete only when it passes.

## Known issues
- Claude cannot push to this repo yet (Claude GitHub App access needed).

## Open questions
1. Include the Pisyst internship? Without it, "4+ years" is not supported by the timeline.
2. Are "Gluco QR" (old site) and "Hemo QR" (resume) the same product?
3. Oil Edge: are order/delivery tracking and price visibility built, or only planned?
4. Is there a link for the open-source theming contribution?
5. Is publishing Client Portal metrics and stack allowed by the employer?
6. Final URL: keep `mrbooring.github.io` (recommended) or `mrbooring.github.io/portfolio/`?

## Next steps
1. Answer the open questions (1 and 6 matter most).
2. Grant push access.
3. Phase 1: add CI, theme system, responsive utilities, common widgets, app shell.
