import 'package:flutter/material.dart';

import '../theme/colors.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionTitle({super.key, required this.title, this.subtitle = ''});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondary = isDark ? AppColors.textSecondary : LightColors.textSecondary;
    final primary = isDark ? AppColors.primary : LightColors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -0.5),
        ),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(subtitle, style: TextStyle(fontSize: 16, color: secondary)),
        ],
        const SizedBox(height: 24),
        Container(width: 56, height: 4, decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(2))),
      ],
    );
  }
}
