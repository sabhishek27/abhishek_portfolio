import 'package:flutter/material.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/entities/skill_group.dart';

/// 03 Skills — Animated proficiency bars and frosted stack tag pills.
class SkillsSection extends StatelessWidget {
  const SkillsSection({required this.skillGroups, super.key});

  final List<SkillGroup> skillGroups;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = AppBreakpoints.isDesktop(width);
    final isMobile = AppBreakpoints.isMobile(width);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.desktopContentMaxWidth,
        ),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: tokens.glassBorder),
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
            vertical: isMobile ? AppSpacing.gutterLg : AppSpacing.section,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isMobile ? '03 Skills' : '03 TECHNICAL SKILLS',
                style: AppTypography.labelMd(color: tokens.accentPrimary),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Text(
                isMobile ? 'Technical Stack' : 'Stack & Engineering Depth',
                style: isMobile
                    ? AppTypography.headlineLgMobile(color: tokens.primaryText)
                    : AppTypography.headlineLg(color: tokens.primaryText),
              ),
              SizedBox(
                height: isMobile ? AppSpacing.gutterMd : AppSpacing.gutterXl,
              ),
              if (isDesktop)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < skillGroups.length; i++) ...[
                        Expanded(
                          child: _SkillGroupCard(
                            group: skillGroups[i],
                            isMobile: false,
                          ),
                        ),
                        if (i != skillGroups.length - 1)
                          const SizedBox(width: AppSpacing.gutterLg),
                      ],
                    ],
                  ),
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < skillGroups.length; i++) ...[
                      _SkillGroupCard(
                        group: skillGroups[i],
                        isMobile: isMobile,
                      ),
                      if (i != skillGroups.length - 1)
                        SizedBox(
                          height: isMobile
                              ? AppSpacing.gutterSm
                              : AppSpacing.gutterMd,
                        ),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillGroupCard extends StatefulWidget {
  const _SkillGroupCard({
    required this.group,
    required this.isMobile,
  });

  final SkillGroup group;
  final bool isMobile;

  @override
  State<_SkillGroupCard> createState() => _SkillGroupCardState();
}

class _SkillGroupCardState extends State<_SkillGroupCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GlassContainer(
        borderRadius: AppSpacing.radiusMd,
        padding: EdgeInsets.all(
          widget.isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
        ),
        borderColor:
            _hovering ? tokens.glassBorderHighlight : tokens.glassBorder,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.group.title,
                    overflow: TextOverflow.ellipsis,
                    style: widget.isMobile
                        ? AppTypography.labelLg(color: tokens.primaryText)
                        : AppTypography.headlineSm(color: tokens.primaryText),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Text(
                  widget.group.percentageLabel,
                  style: AppTypography.labelMd(color: tokens.accentPrimary)
                      .copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              child: Container(
                height: 6,
                width: double.infinity,
                color: tokens.progressTrack,
                child: disableAnimations
                    ? FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: widget.group.proficiency,
                        child: Container(color: tokens.accentPrimary),
                      )
                    : TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: 0,
                          end: widget.group.proficiency,
                        ),
                        duration: const Duration(milliseconds: 800),
                        curve: AppSpacing.surfaceEnterCurve,
                        builder: (context, value, _) {
                          return FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: value,
                            child: Container(
                              decoration: BoxDecoration(
                                color: tokens.accentPrimary,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            Wrap(
              spacing: AppSpacing.gutterXs,
              runSpacing: AppSpacing.gutterXs,
              children: [
                for (final skill in widget.group.skills)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: tokens.chipFill,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                      border: Border.all(color: tokens.glassBorder),
                    ),
                    child: Text(
                      skill,
                      style: AppTypography.labelMd(color: tokens.primaryText),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
