import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/colors.dart';
import '../widgets/section_title.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.border : LightColors.border;
    final surface = isDark ? AppColors.surface : LightColors.surface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Contato',
            subtitle: 'Vamos conversar sobre backend, sistemas distribuídos ou oportunidades',
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: border),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 600;
                final items = [
                  _ContactItem(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: 'joabesoaresgranvile.soares@gmail.com',
                    url: 'mailto:joabesoaresgranvile.soares@gmail.com',
                    onTap: _open,
                  ),
                  _ContactItem(
                    icon: Icons.code,
                    label: 'GitHub',
                    value: 'github.com/joabegranvile',
                    url: 'https://github.com/joabegranvile',
                    onTap: _open,
                  ),
                  _ContactItem(
                    icon: Icons.work_outline,
                    label: 'LinkedIn',
                    value: 'linkedin.com/in/joabegranvile',
                    url: 'https://linkedin.com/in/joabegranvile',
                    onTap: _open,
                  ),
                ];

                if (!isWide) {
                  return Column(children: items);
                }
                return Row(
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0) Container(width: 1, height: 80, color: border),
                      Expanded(child: items[i]),
                    ],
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

class _ContactItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String url;
  final Future<void> Function(String) onTap;

  const _ContactItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.url,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark ? AppColors.textSecondary : LightColors.textSecondary;
    final primary = isDark ? AppColors.primary : LightColors.primary;

    return InkWell(
      onTap: () => onTap(url),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: primary, size: 28),
            const SizedBox(height: 8),
            Text(label, style: TextStyle(fontSize: 12, color: secondary)),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
