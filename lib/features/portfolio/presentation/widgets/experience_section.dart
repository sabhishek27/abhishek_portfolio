import 'package:flutter/material.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/entities/experience_item.dart';

/// 01 EXPERIENCE — Interactive accordion group controlled by [PortfolioBloc].
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({
    required this.experiences,
    required this.expandedIds,
    required this.onToggleItem,
    super.key,
  });

  final List<ExperienceItem> experiences;
  final Set<String> expandedIds;
  final ValueChanged<String> onToggleItem;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = AppBreakpoints.isDesktop(width);
    final isMobile = AppBreakpoints.isMobile(width);

    final headingBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '01 EXPERIENCE',
          style: AppTypography.labelMd(color: tokens.accentPrimary),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        Text(
          isMobile ? 'Work Timeline' : 'Shipping production apps at scale.',
          style: isMobile
              ? AppTypography.headlineLgMobile(color: tokens.primaryText)
              : AppTypography.headlineLg(color: tokens.primaryText),
        ),
        if (!isMobile) ...[
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            'Expand any role to inspect architecture choices, performance gains, and team impact.',
            style: AppTypography.bodyMd(color: tokens.mutedText),
          ),
        ],
      ],
    );

    final accordionList = Column(
      children: [
        for (var i = 0; i < experiences.length; i++) ...[
          _ExperienceAccordionCard(
            item: experiences[i],
            isExpanded: expandedIds.contains(experiences[i].id),
            isMobile: isMobile,
            onTap: () => onToggleItem(experiences[i].id),
          ),
          if (i != experiences.length - 1)
            SizedBox(
              height: isMobile ? AppSpacing.gutterSm : AppSpacing.gutterMd,
            ),
        ],
      ],
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.desktopContentMaxWidth,
        ),
        child: Container(
          decoration: isMobile
              ? BoxDecoration(
                  border: Border(
                    top: BorderSide(color: tokens.glassBorder),
                  ),
                )
              : null,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
            vertical: isMobile ? AppSpacing.gutterLg : AppSpacing.section,
          ),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 4, child: headingBlock),
                    const SizedBox(width: AppSpacing.gutterXl),
                    Expanded(flex: 8, child: accordionList),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    headingBlock,
                    const SizedBox(height: AppSpacing.gutterMd),
                    accordionList,
                  ],
                ),
        ),
      ),
    );
  }
}

class _ExperienceAccordionCard extends StatefulWidget {
  const _ExperienceAccordionCard({
    required this.item,
    required this.isExpanded,
    required this.isMobile,
    required this.onTap,
  });

  final ExperienceItem item;
  final bool isExpanded;
  final bool isMobile;
  final VoidCallback onTap;

  @override
  State<_ExperienceAccordionCard> createState() =>
      _ExperienceAccordionCardState();
}

class _ExperienceAccordionCardState extends State<_ExperienceAccordionCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final padding =
        widget.isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg;
    final bgColor =
        widget.isExpanded ? tokens.accordionOpenBg : tokens.glassSurface;
    final borderColor = widget.isExpanded
        ? tokens.accordionOpenBorder
        : (_hovering ? tokens.glassBorderHighlight : tokens.glassBorder);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GlassContainer(
        borderRadius: AppSpacing.radiusMd,
        backgroundColor: bgColor,
        borderColor: borderColor,
        boxShadow: widget.isExpanded
            ? [
                BoxShadow(
                  color: tokens.primaryButtonBg.withValues(alpha: 0.14),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              key: Key('experience_header_${widget.item.id}'),
              onTap: widget.onTap,
              child: Padding(
                padding: EdgeInsets.all(padding),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.item.fullHeading,
                            style: widget.isMobile
                                ? AppTypography.labelLg(
                                    color: tokens.primaryText,
                                  )
                                : AppTypography.headlineSm(
                                    color: tokens.primaryText,
                                  ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.isMobile
                                ? '${widget.item.period} · ${widget.item.location}'
                                : '${widget.item.period} · ${widget.item.location}',
                            style: AppTypography.labelMd(
                              color: widget.isExpanded
                                  ? tokens.primaryText
                                  : tokens.secondaryText,
                            ).copyWith(
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    AnimatedRotation(
                      turns: widget.isExpanded ? 0.5 : 0.0,
                      duration: AppSpacing.stateChangeDuration,
                      child: Icon(
                        Icons.expand_more_rounded,
                        color: widget.isExpanded
                            ? tokens.primaryText
                            : tokens.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: AppSpacing.stateChangeDuration,
              curve: Curves.easeOut,
              child: widget.isExpanded
                  ? Container(
                      padding: EdgeInsets.fromLTRB(
                        padding,
                        widget.isMobile
                            ? AppSpacing.gutterSm
                            : AppSpacing.gutterMd,
                        padding,
                        padding,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(color: tokens.glassBorder),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.item.description,
                            style: widget.isMobile
                                ? AppTypography.bodySm(
                                    color: tokens.primaryText,
                                  )
                                : AppTypography.bodyMd(
                                    color: tokens.primaryText,
                                  ),
                          ),
                          if (!widget.isMobile &&
                              widget.item.tags.isNotEmpty) ...[
                            const SizedBox(height: AppSpacing.gutterMd),
                            Wrap(
                              spacing: AppSpacing.gutterXs,
                              runSpacing: AppSpacing.gutterXs,
                              children: [
                                for (final tag in widget.item.tags)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: tokens.chipFill,
                                      borderRadius: BorderRadius.circular(
                                        AppSpacing.radiusFull,
                                      ),
                                      border: Border.all(
                                        color: tokens.glassBorder,
                                      ),
                                    ),
                                    child: Text(
                                      tag,
                                      style: AppTypography.labelMd(
                                        color: tokens.primaryText,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
