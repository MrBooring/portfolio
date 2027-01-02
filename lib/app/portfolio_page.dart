import 'package:flutter/rendering.dart' show RenderAbstractViewport;
import 'package:material_ui/material_ui.dart';

import '../core/motion/reduced_motion.dart';
import '../core/scroll/smooth_scroll_controller.dart';
import '../core/theme/app_motion.dart';
import '../core/theme/app_spacing.dart';
import '../features/about/about_section.dart';
import '../features/achievements/achievements_section.dart';
import '../features/background/ambient_background.dart';
import '../features/contact/contact_section.dart';
import '../features/education/education_section.dart';
import '../features/experience/experience_section.dart';
import '../features/footer/site_footer.dart';
import '../features/hero/hero_section.dart';
import '../features/navigation/nav_bar.dart';
import '../features/navigation/portfolio_section.dart';
import '../features/playground/code_preview_section.dart';
import '../features/projects/projects_section.dart';
import '../features/skills/skills_section.dart';

/// The single scrolling page. Sections are added here phase by phase.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scroll = SmoothScrollController();
  final _keys = {
    for (final section in PortfolioSection.values) section: GlobalKey(),
  };
  final _active = ValueNotifier(PortfolioSection.home);
  final _scrolled = ValueNotifier(false);
  final _heroVisible = ValueNotifier(true);
  final _pointer = ValueNotifier<Offset?>(null);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scroll.smooth = !context.reduceMotion;
  }

  @override
  void dispose() {
    _scroll.dispose();
    _active.dispose();
    _scrolled.dispose();
    _heroVisible.dispose();
    _pointer.dispose();
    super.dispose();
  }

  /// Scroll offset that puts [section] just under the navigation bar.
  double? _offsetOf(PortfolioSection section) {
    final box = _keys[section]!.currentContext?.findRenderObject();
    if (box == null) return null;
    final reveal = RenderAbstractViewport.of(box).getOffsetToReveal(box, 0);
    return reveal.offset - AppSpacing.navHeight;
  }

  void _onScroll() {
    final position = _scroll.position;
    _scrolled.value = position.pixels > AppSpacing.xs;
    _heroVisible.value = position.pixels < position.viewportDimension;

    var current = PortfolioSection.home;
    final marker = position.pixels + position.viewportDimension * 0.35;
    for (final section in PortfolioSection.values) {
      final offset = _offsetOf(section);
      if (offset != null && offset <= marker) current = section;
    }
    // The last section may be too short to reach the marker.
    if (position.pixels >= position.maxScrollExtent - 1) {
      current = PortfolioSection.values.last;
    }
    _active.value = current;
  }

  void _goTo(PortfolioSection section) {
    final offset = section == PortfolioSection.home ? 0.0 : _offsetOf(section);
    if (offset == null) return;
    final target = offset.clamp(0.0, _scroll.position.maxScrollExtent);
    if (context.reduceMotion) {
      _scroll.jumpTo(target);
    } else {
      _scroll.animateTo(
        target,
        duration: AppMotion.scroll,
        curve: AppMotion.standard,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PrimaryScrollController(
      controller: _scroll,
      child: Focus(
        autofocus: true,
        child: _page(),
      ),
    );
  }

  Widget _page() {
    return Scaffold(
      body: MouseRegion(
        onHover: (event) => _pointer.value = event.localPosition,
        onExit: (_) => _pointer.value = null,
        child: Stack(
          children: [
            Positioned.fill(child: AmbientBackground(pointer: _pointer)),
            Positioned.fill(
              child: SelectionArea(
                child: SingleChildScrollView(
                  primary: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    // Separate layers, so scrolling reuses painted ones.
                    children: [
                      HeroSection(
                        key: _keys[PortfolioSection.home],
                        visible: _heroVisible,
                        onViewProjects: () => _goTo(PortfolioSection.projects),
                      ),
                      const AchievementsSection(),
                      SkillsSection(key: _keys[PortfolioSection.skills]),
                      AboutSection(key: _keys[PortfolioSection.about]),
                      ExperienceSection(
                        key: _keys[PortfolioSection.experience],
                      ),
                      ProjectsSection(key: _keys[PortfolioSection.projects]),
                      const EducationSection(),
                      const CodePreviewSection(),
                      ContactSection(key: _keys[PortfolioSection.contact]),
                      SiteFooter(
                        onBackToTop: () => _goTo(PortfolioSection.home),
                      ),
                    ].map((s) => RepaintBoundary(child: s)).toList(),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ListenableBuilder(
                listenable: Listenable.merge([_active, _scrolled]),
                builder: (context, _) => NavBar(
                  active: _active.value,
                  scrolled: _scrolled.value,
                  onSelected: _goTo,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
