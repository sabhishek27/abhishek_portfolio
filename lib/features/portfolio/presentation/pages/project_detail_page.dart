import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/entities/project_category.dart';
import '../../domain/entities/project_item.dart';
import '../bloc/portfolio_bloc.dart';
import '../bloc/portfolio_event.dart';
import '../bloc/portfolio_state.dart';

/// Deep-linkable Project Case Study modal/detail screen (`/projects/:id`).
class ProjectDetailPage extends StatelessWidget {
  const ProjectDetailPage({required this.projectId, super.key});

  final String projectId;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = AppBreakpoints.isMobile(width);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            _close(context),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _close(context),
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(
                  isMobile ? AppSpacing.gutterMd : AppSpacing.gutterLg,
                ),
                child: GestureDetector(
                  onTap: () {},
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isMobile ? 448 : 576,
                    ),
                    child: BlocBuilder<PortfolioBloc, PortfolioState>(
                      builder: (context, state) {
                        final project = state.findProjectById(projectId);
                        if (project == null) {
                          return _NotFoundCard(
                            onClose: () => _close(context),
                          );
                        }
                        return _ProjectDetailCard(
                          project: project,
                          isMobile: isMobile,
                          tokens: tokens,
                          onClose: () => _close(context),
                          onDiscuss: () {
                            context.read<PortfolioBloc>().add(
                                  const SetActiveSection(
                                    PortfolioSection.contact,
                                  ),
                                );
                            context.go(
                              AppRoutes.homeWithSection(
                                PortfolioSection.contact.id,
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _close(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.home);
    }
  }
}

class _ProjectDetailCard extends StatelessWidget {
  const _ProjectDetailCard({
    required this.project,
    required this.isMobile,
    required this.tokens,
    required this.onClose,
    required this.onDiscuss,
  });

  final ProjectItem project;
  final bool isMobile;
  final PortfolioThemeExtension tokens;
  final VoidCallback onClose;
  final VoidCallback onDiscuss;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: AppSpacing.radiusLg,
      blurSigma: 20,
      backgroundColor: tokens.glassSurfaceElevated,
      padding: EdgeInsets.all(
        isMobile ? AppSpacing.gutterLg : AppSpacing.gutterXl,
      ),
      boxShadow: [
        BoxShadow(
          color: tokens.primaryButtonBg.withValues(alpha: 0.2),
          blurRadius: 32,
          offset: const Offset(0, 12),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.meta,
                      style: AppTypography.labelMd(color: tokens.accentPrimary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      project.title,
                      style: AppTypography.headlineMd(color: tokens.primaryText),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.gutterSm),
              InkWell(
                key: const Key('project_modal_close_icon'),
                borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
                onTap: onClose,
                child: Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: tokens.secondaryButtonBg,
                    borderRadius: BorderRadius.circular(
                      AppSpacing.radiusDefault,
                    ),
                    border: Border.all(color: tokens.glassBorder),
                  ),
                  child: Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: tokens.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Text(
            project.fullDescription,
            style: isMobile
                ? AppTypography.bodySm(color: tokens.secondaryText)
                : AppTypography.bodyMd(color: tokens.secondaryText),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Text(
            'ARCHITECTURE HIGHLIGHTS',
            style: AppTypography.labelMd(color: tokens.accentPrimary),
          ),
          const SizedBox(height: AppSpacing.gutterXs),
          for (final item in project.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 7),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: tokens.accentPrimary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterXs),
                  Expanded(
                    child: Text(
                      item,
                      style: AppTypography.bodySm(color: tokens.primaryText),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.gutterSm),
          Text(
            'TECH STACK',
            style: AppTypography.labelMd(color: tokens.secondaryText),
          ),
          const SizedBox(height: AppSpacing.gutterXs),
          Wrap(
            spacing: AppSpacing.gutterXs,
            runSpacing: AppSpacing.gutterXs,
            children: [
              for (final tech in project.stack)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.chipFill,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                    border: Border.all(color: tokens.glassBorder),
                  ),
                  child: Text(
                    tech,
                    style: AppTypography.labelMd(color: tokens.primaryText),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Container(
            padding: const EdgeInsets.all(AppSpacing.gutterMd),
            decoration: BoxDecoration(
              color: tokens.accordionOpenBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
              border: Border.all(color: tokens.accordionOpenBorder),
            ),
            child: Text(
              project.metricsBanner,
              style: AppTypography.labelMd(color: tokens.primaryText),
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isMobile) ...[
                Expanded(
                  child: _ModalButton(
                    key: const Key('project_modal_dismiss_btn'),
                    label: 'Close',
                    isPrimary: false,
                    onTap: onClose,
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: _ModalButton(
                    key: const Key('project_modal_discuss_btn'),
                    label: 'Discuss',
                    icon: Icons.mail_outline_rounded,
                    isPrimary: true,
                    onTap: onDiscuss,
                  ),
                ),
              ] else ...[
                _ModalButton(
                  key: const Key('project_modal_dismiss_btn'),
                  label: 'Close',
                  isPrimary: false,
                  onTap: onClose,
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                _ModalButton(
                  key: const Key('project_modal_discuss_btn'),
                  label: 'Discuss Similar Build',
                  icon: Icons.mail_outline_rounded,
                  isPrimary: true,
                  onTap: onDiscuss,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ModalButton extends StatelessWidget {
  const _ModalButton({
    required this.label,
    required this.isPrimary,
    required this.onTap,
    this.icon,
    super.key,
  });

  final String label;
  final bool isPrimary;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterMd,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: isPrimary ? tokens.primaryButtonBg : tokens.secondaryButtonBg,
          borderRadius: BorderRadius.circular(AppSpacing.radiusDefault),
          border: Border.all(
            color: isPrimary ? tokens.primaryButtonBorder : tokens.glassBorder,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: tokens.primaryButtonText),
              const SizedBox(width: AppSpacing.gutterXs),
            ],
            Text(
              label,
              style: AppTypography.labelLg(
                color: isPrimary
                    ? tokens.primaryButtonText
                    : tokens.secondaryButtonText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotFoundCard extends StatelessWidget {
  const _NotFoundCard({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return GlassContainer(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Project not found',
            style: AppTypography.headlineSm(color: tokens.primaryText),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          _ModalButton(
            label: 'Back to Portfolio',
            isPrimary: true,
            onTap: onClose,
          ),
        ],
      ),
    );
  }
}
