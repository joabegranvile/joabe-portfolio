import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'stores/portfolio_store.dart';
import 'theme/app_theme.dart';
import 'theme/colors.dart';
import 'widgets/architecture_section.dart';
import 'widgets/contact_section.dart';
import 'widgets/hero_section.dart';
import 'widgets/projects_section.dart';
import 'widgets/skills_section.dart';
import 'widgets/status_section.dart';

void main() {
  runApp(const JoabePortfolio());
}

class JoabePortfolio extends StatelessWidget {
  const JoabePortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return const PortfolioApp();
  }
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final store = PortfolioStore();

    return Observer(
      builder: (_) {
        return MaterialApp(
          title: 'Joabe Granvile — Portfólio',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(store.isDarkMode),
          home: HomePage(store: store),
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  final PortfolioStore store;

  const HomePage({super.key, required this.store});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  // Scroll targets: key-based, resolved lazily.
  GlobalKey? _skillsKey;
  GlobalKey? _projectsKey;
  GlobalKey? _contactKey;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null) return;
    final offset = box.localToGlobal(Offset.zero).dy + _scrollController.offset;
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;

    return Scaffold(
      body: Scrollbar(
        controller: _scrollController,
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Navbar (sticky via SliverAppBar-like manual approach: keep it
              // fixed by placing it outside the scroll view and using a
              // Column with Expanded scroller).
              _TopBar(
                store: store,
                onHomeTap: _scrollToTop,
                onSkillsTap: () => _scrollTo(_skillsKey!),
                onProjectsTap: () => _scrollTo(_projectsKey!),
                onContactTap: () => _scrollTo(_contactKey!),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.72,
                child: HeroSection(
                  onProjectsTap: () => _scrollTo(_projectsKey!),
                  onContactTap: () => _scrollTo(_contactKey!),
                ),
              ),
              _SectionWrapper(
                key: _skillsKey = GlobalKey(),
                child: SkillsSection(scrollController: _scrollController),
              ),
              StatusSection(scrollController: _scrollController),
              ArchitectureSection(scrollController: _scrollController),
              _SectionWrapper(
                key: _projectsKey = GlobalKey(),
                child: ProjectsSection(scrollController: _scrollController),
              ),
              _SectionWrapper(
                key: _contactKey = GlobalKey(),
                child: ContactSection(scrollController: _scrollController),
              ),
              _Footer(store: store),
            ],
          ),
        ),
      ),
    );
  }
}

/// Simple wrapper to attach a GlobalKey to a scrollable section.
class _SectionWrapper extends StatelessWidget {
  final Widget child;

  const _SectionWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) => child;
}

class _TopBar extends StatelessWidget {
  final PortfolioStore store;
  final VoidCallback onHomeTap;
  final VoidCallback onSkillsTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onContactTap;

  const _TopBar({
    required this.store,
    required this.onHomeTap,
    required this.onSkillsTap,
    required this.onProjectsTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;
    final primary = isDark ? AppColors.primary : LightColors.primary;
    final surface = isDark ? AppColors.surface : LightColors.surface;

    return Container(
      decoration: BoxDecoration(
        color: surface.withValues(alpha: 0.8),
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.border : LightColors.border,
          ),
        ),
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            child: Row(
              children: [
                InkWell(
                  onTap: onHomeTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 4,
                    ),
                    child: Text(
                      'jg.dev',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                        color: primary,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Wrap(
                  spacing: 24,
                  children: [
                    _NavLink(label: 'Início', onTap: onHomeTap),
                    _NavLink(label: 'Stack', onTap: onSkillsTap),
                    _NavLink(label: 'Projetos', onTap: onProjectsTap),
                    _NavLink(label: 'Contato', onTap: onContactTap),
                  ],
                ),
                const SizedBox(width: 24),
                Observer(
                  builder: (_) => IconButton(
                    onPressed: store.toggleTheme,
                    tooltip: 'Alternar tema',
                    icon: Icon(
                      store.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      color: secondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _NavLink({required this.label, required this.onTap});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;
    final primary = isDark ? AppColors.primary : LightColors.primary;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 180),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: _hovered ? primary : secondary,
            ),
            child: Text(widget.label),
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  final PortfolioStore store;

  const _Footer({required this.store});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      color: isDark ? AppColors.surface : LightColors.surface,
      child: Text(
        '© ${DateTime.now().year} Joabe Granvile · Feito com Flutter & MobX',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 13, color: secondary),
      ),
    );
  }
}
