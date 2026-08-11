import 'package:flutter/material.dart';

import '../theme/colors.dart';
import '../widgets/fade_in_section.dart';
import '../widgets/section_title.dart';

class StatusSection extends StatelessWidget {
  final ScrollController scrollController;

  const StatusSection({super.key, required this.scrollController});

  static const _services = <_Service>[
    _Service('TypeScript', 99.98, 'operational', 'Node.js runtime'),
    _Service('NestJS', 99.96, 'operational', 'API framework'),
    _Service('PostgreSQL', 99.99, 'operational', 'primary database'),
    _Service('Redis', 99.97, 'operational', 'cache & queues'),
    _Service('Kubernetes', 99.95, 'operational', 'GKE cluster'),
    _Service('Terraform', 99.99, 'operational', 'IaC provisioning'),
    _Service('Datadog', 99.94, 'operational', 'observability'),
    _Service('GitHub Actions', 99.93, 'operational', 'CI/CD pipeline'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.border : LightColors.border;
    final surface = isDark ? AppColors.surface : LightColors.surface;
    final secondary = isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;
    final accent = isDark ? AppColors.accent : LightColors.accent;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Status',
            subtitle: 'Meu ecossistema de desenvolvimento',
          ),
          const SizedBox(height: 24),
          FadeInSection(
            scrollController: scrollController,
            child: Container(
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: accent,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.6),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'ALL SYSTEMS OPERATIONAL',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'uptime 24/7',
                          style: TextStyle(fontSize: 12, color: secondary),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: border),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth > 900;
                      final columns = isWide ? 4 : (constraints.maxWidth > 600 ? 2 : 1);

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: isWide ? 3.2 : 2.6,
                        ),
                        itemCount: _services.length,
                        itemBuilder: (context, index) => _ServiceRow(
                          service: _services[index],
                          isDark: isDark,
                          accent: accent,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Service {
  final String name;
  final double uptime;
  final String status;
  final String description;

  const _Service(this.name, this.uptime, this.status, this.description);
}

class _ServiceRow extends StatelessWidget {
  final _Service service;
  final bool isDark;
  final Color accent;

  const _ServiceRow({
    required this.service,
    required this.isDark,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final border = isDark ? AppColors.border : LightColors.border;
    final secondary = isDark
        ? AppColors.textSecondary
        : LightColors.textSecondary;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.background
            : LightColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  service.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '${service.uptime.toStringAsFixed(2)}%',
                style: TextStyle(fontSize: 12, color: secondary),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            service.description,
            style: TextStyle(fontSize: 11, color: secondary),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
