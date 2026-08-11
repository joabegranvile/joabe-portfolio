import 'package:flutter/material.dart';

import '../theme/colors.dart';
import '../widgets/fade_in_section.dart';
import '../widgets/section_title.dart';

class ArchitectureSection extends StatelessWidget {
  final ScrollController scrollController;

  const ArchitectureSection({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Arquitetura',
            subtitle: 'Como eu vejo um sistema distribuído',
          ),
          const SizedBox(height: 24),
          FadeInSection(
            scrollController: scrollController,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 800;

                if (!isWide) {
                  return Column(
                    children: [
                      const _NodeBox(
                        icon: Icons.shield_outlined,
                        label: 'API Gateway',
                        detail: 'REST · GraphQL · Rate limiting',
                        emphasized: true,
                      ),
                      const SizedBox(height: 12),
                      const _ConnectorLine(),
                      const SizedBox(height: 12),
                      const _NodeBox(
                        icon: Icons.rocket_launch_outlined,
                        label: 'Microsserviços',
                        detail: 'NestJS · eventos · filas',
                      ),
                      const SizedBox(height: 12),
                      const _ConnectorLine(),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          _NodeBox(
                            icon: Icons.storage_outlined,
                            label: 'PostgreSQL',
                            detail: 'fonte da verdade',
                            compact: true,
                          ),
                          SizedBox(width: 12),
                          _NodeBox(
                            icon: Icons.memory_outlined,
                            label: 'Redis',
                            detail: 'cache · filas',
                            compact: true,
                          ),
                        ],
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    const _NodeBox(
                      icon: Icons.shield_outlined,
                      label: 'API Gateway',
                      detail: 'REST · GraphQL · Rate limiting',
                      emphasized: true,
                    ),
                    const SizedBox(height: 16),
                    const _ConnectorLine(),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 0; i < 3; i++) ...[
                          if (i > 0) const SizedBox(width: 24),
                          const _NodeBox(
                            icon: Icons.rocket_launch_outlined,
                            label: 'Microsserviço',
                            detail: 'NestJS · eventos',
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 16),
                    const _ConnectorLine(),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        _NodeBox(
                          icon: Icons.storage_outlined,
                          label: 'PostgreSQL',
                          detail: 'fonte da verdade',
                        ),
                        SizedBox(width: 24),
                        _NodeBox(
                          icon: Icons.memory_outlined,
                          label: 'Redis',
                          detail: 'cache · filas',
                        ),
                        SizedBox(width: 24),
                        _NodeBox(
                          icon: Icons.visibility_outlined,
                          label: 'Datadog',
                          detail: 'observabilidade',
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _NodeBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String detail;
  final bool emphasized;
  final bool compact;

  const _NodeBox({
    required this.icon,
    required this.label,
    required this.detail,
    this.emphasized = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.border : LightColors.border;
    final surface = isDark ? AppColors.surface : LightColors.surface;
    final primary = isDark ? AppColors.primary : LightColors.primary;
    final secondary = isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;

    return Container(
      width: compact ? 150 : 210,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: emphasized
            ? primary.withValues(alpha: 0.1)
            : surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: emphasized ? primary : border,
          width: emphasized ? 1.5 : 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: primary, size: 22),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: emphasized ? primary : null,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            detail,
            style: TextStyle(fontSize: 11, color: secondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ConnectorLine extends StatelessWidget {
  const _ConnectorLine();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = isDark ? AppColors.primary : LightColors.primary;

    return Container(
      width: 2,
      height: 20,
      color: color.withValues(alpha: 0.4),
    );
  }
}
