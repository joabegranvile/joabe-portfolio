import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import 'stores/portfolio_store.dart';
import 'theme/app_theme.dart';
import 'theme/colors.dart';
import 'widgets/contact_section.dart';
import 'widgets/hero_section.dart';
import 'widgets/projects_section.dart';
import 'widgets/skills_section.dart';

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

class HomePage extends StatelessWidget {
  final PortfolioStore store;
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  HomePage({super.key, required this.store});

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Scrollbar(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopBar(
                store: store,
                onProjectsTap: () => _scrollTo(_projectsKey),
                onContactTap: () => _scrollTo(_contactKey),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: HeroSection(
                  onProjectsTap: () => _scrollTo(_projectsKey),
                  onContactTap: () => _scrollTo(_contactKey),
                ),
              ),
              Container(
                key: _projectsKey,
                padding: const EdgeInsets.only(top: 24),
                child: const SkillsSection(),
              ),
              const ProjectsSection(),
              Container(key: _contactKey, child: const ContactSection()),
              _Footer(store: store),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final PortfolioStore store;
  final VoidCallback onProjectsTap;
  final VoidCallback onContactTap;

  const _TopBar({
    required this.store,
    required this.onProjectsTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark ? AppColors.textSecondary : LightColors.textSecondary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Row(
        children: [
          const Text(
            'jg.dev',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: 1),
          ),
          const Spacer(),
          Wrap(
            spacing: 24,
            children: [
              _NavLink(label: 'Início', onTap: () {}),
              _NavLink(label: 'Stack', onTap: () {}),
              _NavLink(label: 'Projetos', onTap: onProjectsTap),
              _NavLink(label: 'Contato', onTap: onContactTap),
            ],
          ),
          const SizedBox(width: 24),
          Observer(
            builder: (_) => IconButton(
              onPressed: store.toggleTheme,
              tooltip: 'Alternar tema',
              icon: Icon(store.isDarkMode ? Icons.light_mode : Icons.dark_mode, color: secondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _NavLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark ? AppColors.textSecondary : LightColors.textSecondary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: secondary)),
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
    final secondary = isDark ? AppColors.textSecondary : LightColors.textSecondary;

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
