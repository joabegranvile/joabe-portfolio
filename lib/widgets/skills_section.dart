import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/colors.dart';
import '../widgets/fade_in_section.dart';
import '../widgets/section_title.dart';

class SkillsSection extends StatelessWidget {
  final ScrollController scrollController;

  const SkillsSection({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.border : LightColors.border;
    final primary = isDark ? AppColors.primary : LightColors.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Stack',
            subtitle: 'Tecnologias que uso no dia a dia',
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: skills.asMap().entries.map((entry) {
              final index = entry.key;
              final skill = entry.value;
              return FadeInSection(
                scrollController: scrollController,
                duration: Duration(milliseconds: 400 + index * 60),
                offset: const Offset(0, 0.04),
                child: _SkillChip(skill: skill, border: border, primary: primary, isDark: isDark),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatefulWidget {
  final String skill;
  final Color border;
  final Color primary;
  final bool isDark;

  const _SkillChip({required this.skill, required this.border, required this.primary, required this.isDark});

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: _hovered
              ? widget.primary.withValues(alpha: 0.1)
              : (widget.isDark ? AppColors.surface : LightColors.surface),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: _hovered ? widget.primary.withValues(alpha: 0.5) : widget.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: widget.primary,
                shape: BoxShape.circle,
                boxShadow: _hovered
                    ? [BoxShadow(color: widget.primary.withValues(alpha: 0.5), blurRadius: 6)]
                    : null,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              widget.skill,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: _hovered ? widget.primary : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
