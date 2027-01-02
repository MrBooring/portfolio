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
- [x] Phase 5: achievements, education, contact, footer (on `phase-5-closing`)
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

## Motion redesign (done, on `motion-showcase`, CI green)
- Experience: a light tours oldest to newest in a loop, autoplaying (`features/experience/`), with a
  card with a "Problem statement" and one paragraph on the solution and impact. Story text is in
  `data/portfolio_content.dart` and awaits the owner's corrections.
- Projects: particle-morph showcase (`features/projects/particle_field.dart`,
  `project_showcase.dart`). "More work" stays as a grid.
- Projects auto-advance until picked and pause on hover. Both pause off screen.
- Not yet checked visually or on a real phone (particle performance).

## Next steps
1. Owner: review `phase-5-closing` on desktop and a phone; correct the problem statements.
2. Phase 6 (after approval): motion polish, responsiveness, accessibility and performance.
   Deployment is the owner's, later.
3. Skills are now three drifting rows (owner found the card grid too big).
4. Not approved yet: About as instrument dials.

## Phase 6 (done, CI green)

- Order is now Hero, Measured impact, Technical toolkit, About, Experience, Projects, Education, Contact. Nav links follow it.
- Keyboard scrolling (Page Up/Down and default shortcuts), mobile menu closes on outside tap or Escape, skill rows hold on touch.
- Background grid paints once instead of every frame.
- Long link labels wrap; tests walk the whole page at five sizes, including larger text.
- Browser reduced-motion preference is handled by the Flutter web engine.

## After Phase 6

- SV. logo icons, link preview image (`web/og-image.png`), loading screen.
- Résumé button serving `web/Siddhant_Vedpathak_Resume.pdf` (phone and address removed).
- Eased mouse wheel scrolling; blur reveal removed; each section on its own layer.
- Preview tags assume the site is served from https://mrbooring.github.io/.

- Hero: "SV." forms once from particles (`particle_logo.dart`); owner is trying it, easy to remove.

- Hero figure is `device_visual.dart` (owner approved); `architecture_visual.dart` is unused, kept to switch back. The "From code to screen" trial was removed.

## Content as JSON

- All copy is in `assets/content/portfolio.json`; `ContentRepository` loads it before the first frame.
- Firestore (project `portfolio-163c9`) is read over REST from `content/portfolio`, string field `json`, with a 3s fallback to the bundled file. Rules are in `firestore.rules`. Owner still to add the document and publish the rules.
- Hosting stays on GitHub Pages.
- "Buy me a coffee" appears in Contact once `profile.supportUrl` holds a Razorpay Payment Page link (JSON and Firestore). No backend or keys in the repo.

## Remaining

1. Owner visual check on desktop and a real phone, including frame rate.
2. Owner to verify the wording of the experience stories and figures.
3. Run `flutter pub get` and commit `pubspec.lock`.
4. Deployment (owner, later). Latest work is on `phase-5-closing`, not merged into `main`.
