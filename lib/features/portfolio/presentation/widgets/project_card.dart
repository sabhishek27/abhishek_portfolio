import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/entities/project_item.dart';

/// Interactive frosted glass project card with hover lift and inspect action.
class ProjectCard extends StatefulWidget {
  const ProjectCard({
    required this.project,
    required this.isMobile,
    required this.onInspectPressed,
    super.key,
  });

  final ProjectItem project;
  final bool isMobile;
  final VoidCallback onInspectPressed;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovering = false;
  bool _buttonHovering = false;

  IconData _iconFor(ProjectIconType type) {
    switch (type) {
      case ProjectIconType.banking:
        return Icons.account_balance_rounded;
      case ProjectIconType.incident:
        return Icons.notifications_active_outlined;
      case ProjectIconType.healthcare:
        return Icons.medical_services_outlined;
      case ProjectIconType.logistics:
        return Icons.local_shipping_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final accentColor = widget.project.usesSecondaryAccent
        ? tokens.accentSecondary
        : tokens.accentPrimary;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: AppSpacing.stateChangeDuration,
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovering ? -2.0 : 0.0, 0),
        child: GlassContainer(
          borderRadius: AppSpacing.radiusMd,
          padding: EdgeInsets.all(
            widget.isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
          ),
          borderColor:
              _hovering ? tokens.glassBorderHighlight : tokens.glassBorder,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.project.domainLabel,
                              style: AppTypography.labelMd(color: accentColor),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.project.title,
                              style: AppTypography.headlineSm(
                                color: tokens.primaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      if (widget.isMobile)
                        Text(
                          widget.project.statusBadge.split(' ').first,
                          style: AppTypography.labelMd(
                            color: tokens.secondaryText,
                          ).copyWith(
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        )
                      else
                        Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: tokens.chipFill,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusDefault,
                            ),
                            border: Border.all(color: tokens.glassBorder),
                          ),
                          child: Icon(
                            _iconFor(widget.project.iconType),
                            size: 18,
                            color: accentColor,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Text(
                    widget.project.shortDescription,
                    style: widget.isMobile
                        ? AppTypography.bodySm(color: tokens.secondaryText)
                        : AppTypography.bodyMd(color: tokens.secondaryText),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterMd),
              Container(
                padding: EdgeInsets.only(
                  top: widget.isMobile ? 10 : AppSpacing.gutterMd,
                ),
                decoration: BoxDecoration(
                  border: widget.isMobile
                      ? null
                      : Border(top: BorderSide(color: tokens.glassBorder)),
                ),
                child: Row(
                  mainAxisAlignment: widget.isMobile
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.spaceBetween,
                  children: [
                    if (!widget.isMobile)
                      Flexible(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            right: AppSpacing.gutterSm,
                          ),
                          child: Text(
                            widget.project.statusBadge,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.labelMd(
                              color: tokens.secondaryText,
                            ).copyWith(
                              fontFeatures: const [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                      ),
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      onEnter: (_) => setState(() => _buttonHovering = true),
                      onExit: (_) => setState(() => _buttonHovering = false),
                      child: InkWell(
                        key: Key('inspect_project_${widget.project.id}'),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusDefault,
                        ),
                        onTap: widget.onInspectPressed,
                        child: AnimatedContainer(
                          duration: AppSpacing.stateChangeDuration,
                          padding: EdgeInsets.symmetric(
                            horizontal:
                                widget.isMobile ? 12 : AppSpacing.gutterMd,
                            vertical: widget.isMobile ? 7 : 9,
                          ),
                          decoration: BoxDecoration(
                            color: _buttonHovering
                                ? tokens.primaryButtonBg
                                : tokens.secondaryButtonBg,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusDefault,
                            ),
                            border: Border.all(
                              color: _buttonHovering
                                  ? tokens.primaryButtonBorder
                                  : tokens.glassBorder,
                            ),
                          ),
                          child: Text(
                            widget.isMobile
                                ? 'Inspect Details'
                                : 'Inspect Case Study',
                            style: (widget.isMobile
                                    ? AppTypography.labelMd(
                                        color: _buttonHovering
                                            ? tokens.primaryButtonText
                                            : tokens.primaryText,
                                      )
                                    : AppTypography.labelLg(
                                        color: _buttonHovering
                                            ? tokens.primaryButtonText
                                            : tokens.primaryText,
                                      )),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
