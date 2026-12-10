import 'package:flutter/material.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/project_category.dart';
import '../../domain/entities/project_item.dart';
import 'project_card.dart';

/// 02 PROJECTS — Filterable responsive grid of featured builds.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    required this.projects,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onInspectProject,
    super.key,
  });

  final List<ProjectItem> projects;
  final ProjectCategory selectedCategory;
  final ValueChanged<ProjectCategory> onCategorySelected;
  final ValueChanged<ProjectItem> onInspectProject;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = AppBreakpoints.isDesktop(width);
    final isMobile = AppBreakpoints.isMobile(width);

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isMobile ? '02 PROJECTS' : '02 SELECTED PROJECTS',
          style: AppTypography.labelMd(color: tokens.accentPrimary),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        Text(
          isMobile ? 'Featured Builds' : 'Built with Flutter & Android.',
          style: isMobile
              ? AppTypography.headlineLgMobile(color: tokens.primaryText)
              : AppTypography.headlineLg(color: tokens.primaryText),
        ),
      ],
    );

    final filterChips = Wrap(
      spacing: isMobile ? AppSpacing.gutterXs : AppSpacing.gutterSm,
      runSpacing: AppSpacing.gutterXs,
      children: [
        for (final category in ProjectCategory.values)
          _FilterChipButton(
            key: Key('filter_chip_${category.id}'),
            label: isMobile ? category.mobileLabel : category.webLabel,
            isSelected: selectedCategory == category,
            isMobile: isMobile,
            onTap: () => onCategorySelected(category),
          ),
      ],
    );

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
              if (isDesktop)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    heading,
                    const SizedBox(width: AppSpacing.gutterLg),
                    Flexible(child: filterChips),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heading,
                    const SizedBox(height: AppSpacing.gutterMd),
                    filterChips,
                  ],
                ),
              SizedBox(
                height: isMobile ? AppSpacing.gutterMd : AppSpacing.gutterXl,
              ),
              if (width >= AppBreakpoints.mobileMaxWidth)
                _TwoColumnProjectGrid(
                  projects: projects,
                  isMobile: isMobile,
                  onInspectProject: onInspectProject,
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < projects.length; i++) ...[
                      ProjectCard(
                        project: projects[i],
                        isMobile: true,
                        onInspectPressed: () => onInspectProject(projects[i]),
                      ),
                      if (i != projects.length - 1)
                        const SizedBox(height: AppSpacing.gutterMd),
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

class _TwoColumnProjectGrid extends StatelessWidget {
  const _TwoColumnProjectGrid({
    required this.projects,
    required this.isMobile,
    required this.onInspectProject,
  });

  final List<ProjectItem> projects;
  final bool isMobile;
  final ValueChanged<ProjectItem> onInspectProject;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < projects.length; i += 2) {
      final first = projects[i];
      final second = i + 1 < projects.length ? projects[i + 1] : null;
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ProjectCard(
                  project: first,
                  isMobile: isMobile,
                  onInspectPressed: () => onInspectProject(first),
                ),
              ),
              const SizedBox(width: AppSpacing.gutterLg),
              Expanded(
                child: second != null
                    ? ProjectCard(
                        project: second,
                        isMobile: isMobile,
                        onInspectPressed: () => onInspectProject(second),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < projects.length) {
        rows.add(const SizedBox(height: AppSpacing.gutterLg));
      }
    }
    return Column(children: rows);
  }
}

class _FilterChipButton extends StatefulWidget {
  const _FilterChipButton({
    required this.label,
    required this.isSelected,
    required this.isMobile,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final bool isMobile;
  final VoidCallback onTap;

  @override
  State<_FilterChipButton> createState() => _FilterChipButtonState();
}

class _FilterChipButtonState extends State<_FilterChipButton> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: AppSpacing.stateChangeDuration,
          padding: EdgeInsets.symmetric(
            horizontal: widget.isMobile ? 12 : AppSpacing.gutterMd,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: widget.isSelected
                ? tokens.primaryButtonBg
                : tokens.secondaryButtonBg,
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            border: Border.all(
              color: widget.isSelected
                  ? tokens.primaryButtonBorder
                  : (_hovering
                      ? tokens.glassBorderHighlight
                      : tokens.glassBorder),
            ),
            boxShadow: widget.isSelected
                ? [
                    BoxShadow(
                      color: tokens.primaryButtonBg.withValues(alpha: 0.25),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Text(
            widget.label,
            style: AppTypography.labelMd(
              color: widget.isSelected
                  ? tokens.primaryButtonText
                  : tokens.primaryText,
            ),
          ),
        ),
      ),
    );
  }
}
