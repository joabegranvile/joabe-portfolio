import 'package:flutter/material.dart';

import '../theme/colors.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onProjectsTap;
  final VoidCallback onContactTap;

  const HeroSection({
    super.key,
    required this.onProjectsTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark ? AppColors.textSecondary : LightColors.textSecondary;
    final primary = isDark ? AppColors.primary : LightColors.primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 900;
        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Olá, eu sou',
              style: TextStyle(fontSize: 20, color: secondary),
            ),
            const SizedBox(height: 8),
            Text(
              'Joabe Granvile',
              style: TextStyle(
                fontSize: isWide ? 56 : 40,
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                color: isDark ? AppColors.textPrimary : LightColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Desenvolvedor Backend · Sistemas Distribuídos',
              style: TextStyle(
                fontSize: isWide ? 22 : 18,
                fontWeight: FontWeight.w500,
                color: primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Fintech · PIX · Boletos · Transferências\n'
              'Clean Architecture · SOLID · DDD',
              style: TextStyle(fontSize: 16, height: 1.6, color: secondary),
            ),
            const SizedBox(height: 40),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: onProjectsTap,
                  icon: const Icon(Icons.code),
                  label: const Text('Ver Projetos'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: onContactTap,
                  icon: const Icon(Icons.mail_outline),
                  label: const Text('Entrar em Contato'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                ),
              ],
            ),
          ],
        );

        if (!isWide) return Padding(padding: const EdgeInsets.all(24), child: content);

        return Row(
          children: [
            Expanded(flex: 3, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 40), child: content)),
            const Expanded(flex: 2, child: _TerminalCard()),
          ],
        );
      },
    );
  }
}

class _TerminalCard extends StatelessWidget {
  const _TerminalCard();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.border : LightColors.border;
    final surface = isDark ? AppColors.surface : LightColors.surface;
    final secondary = isDark ? AppColors.textSecondary : LightColors.textSecondary;
    final accent = isDark ? AppColors.accent : LightColors.accent;

    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Dot(color: const Color(0xFFFF5F57)),
              const SizedBox(width: 8),
              _Dot(color: const Color(0xFFFEBC2E)),
              const SizedBox(width: 8),
              _Dot(color: const Color(0xFF28C840)),
              const SizedBox(width: 16),
              Text('~/joabe  zsh', style: TextStyle(fontSize: 13, color: secondary)),
            ],
          ),
          const SizedBox(height: 20),
          _Line(prefix: '➜', prompt: 'whoami', color: accent),
          const SizedBox(height: 6),
          Text('joabe.granvile — backend engineer', style: TextStyle(fontSize: 14, color: secondary)),
          const SizedBox(height: 12),
          _Line(prefix: '➜', prompt: 'cat stack.txt', color: accent),
          const SizedBox(height: 6),
          Text('TS · Node · NestJS · PostgreSQL · Redis', style: TextStyle(fontSize: 14, color: secondary)),
          Text('Docker · K8s · GCP · Terraform', style: TextStyle(fontSize: 14, color: secondary)),
          const SizedBox(height: 12),
          _Line(prefix: '➜', prompt: 'ls ~/projects', color: accent),
          const SizedBox(height: 6),
          Text('microsservices  nest-graphql  terraform-study', style: TextStyle(fontSize: 14, color: secondary)),
          const SizedBox(height: 12),
          _Line(prefix: '➜', prompt: 'git status', color: accent),
          const SizedBox(height: 6),
          Text('✓ working on distributed systems', style: TextStyle(fontSize: 14, color: secondary)),
          const SizedBox(height: 12),
          _Line(prefix: '➜', prompt: '', color: accent, isBlinking: true),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
  }
}

class _Line extends StatelessWidget {
  final String prefix;
  final String prompt;
  final Color color;
  final bool isBlinking;

  const _Line({
    required this.prefix,
    required this.prompt,
    required this.color,
    this.isBlinking = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$prefix ', style: TextStyle(fontSize: 14, color: color, fontWeight: FontWeight.w700)),
        Text(prompt, style: TextStyle(fontSize: 14, color: isBlinking ? color : null)),
      ],
    );
  }
}
