import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ambient_glow_background.dart';
import '../../domain/entities/project_category.dart';
import '../bloc/portfolio_bloc.dart';
import '../bloc/portfolio_event.dart';
import '../bloc/portfolio_state.dart';
import '../widgets/contact_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/kinetic_ticker.dart';
import '../widgets/portfolio_header.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';

/// Main responsive portfolio screen rendering the full animated Cobalt Blueprint
/// layout for both web/desktop and mobile viewports.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({this.initialSection, super.key});

  final PortfolioSection? initialSection;

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ScrollController _scrollController = ScrollController();
  final Map<PortfolioSection, GlobalKey> _sectionKeys = {
    PortfolioSection.top: GlobalKey(),
    PortfolioSection.experience: GlobalKey(),
    PortfolioSection.projects: GlobalKey(),
    PortfolioSection.skills: GlobalKey(),
    PortfolioSection.contact: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    if (widget.initialSection != null) {
      _scheduleScrollTo(widget.initialSection!);
    }
  }

  @override
  void didUpdateWidget(covariant PortfolioPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSection != null &&
        widget.initialSection != oldWidget.initialSection) {
      _scheduleScrollTo(widget.initialSection!);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scheduleScrollTo(PortfolioSection section) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _scrollToSection(section);
      }
    });
  }

  Future<void> _scrollToSection(PortfolioSection section) async {
    context.read<PortfolioBloc>().add(SetActiveSection(section));

    if (section == PortfolioSection.top) {
      if (_scrollController.hasClients) {
        await _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
        );
      }
      return;
    }

    final targetContext = _sectionKeys[section]?.currentContext;
    if (targetContext != null) {
      await Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        alignment: 0.02,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = AppBreakpoints.isMobile(width);

    return Scaffold(
      backgroundColor: tokens.scaffoldBackground,
      body: AmbientGlowBackground(
        child: SafeArea(
          bottom: false,
          child: BlocBuilder<PortfolioBloc, PortfolioState>(
            builder: (context, state) {
              if (state.status == PortfolioStatus.loading ||
                  state.status == PortfolioStatus.initial) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.status == PortfolioStatus.error ||
                  state.bundle == null) {
                return Center(
                  child: Text(
                    state.errorMessage ?? 'Failed to load portfolio.',
                    style: AppTypography.bodyMd(color: tokens.primaryText),
                  ),
                );
              }

              final bundle = state.bundle!;
              return Column(
                children: [
                  PortfolioHeader(
                    profile: bundle.profile,
                    activeSection: state.activeSection,
                    isMobileMenuOpen: state.isMobileMenuOpen,
                    onSectionSelected: _scrollToSection,
                    onToggleMobileMenu: () => context
                        .read<PortfolioBloc>()
                        .add(const ToggleMobileMenu()),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          KeyedSubtree(
                            key: _sectionKeys[PortfolioSection.top],
                            child: HeroSection(
                              profile: bundle.profile,
                              onContactPressed: () =>
                                  _scrollToSection(PortfolioSection.contact),
                              onProjectsPressed: () =>
                                  _scrollToSection(PortfolioSection.projects),
                            ),
                          ),
                          KineticTicker(items: bundle.profile.tickerItems),
                          KeyedSubtree(
                            key: _sectionKeys[PortfolioSection.experience],
                            child: ExperienceSection(
                              experiences: bundle.experiences,
                              expandedIds: state.expandedExperienceIds,
                              onToggleItem: (id) => context
                                  .read<PortfolioBloc>()
                                  .add(ToggleExperienceAccordion(id)),
                            ),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys[PortfolioSection.projects],
                            child: ProjectsSection(
                              projects: state.filteredProjects,
                              selectedCategory: state.selectedCategory,
                              onCategorySelected: (cat) => context
                                  .read<PortfolioBloc>()
                                  .add(FilterProjects(cat)),
                              onInspectProject: (project) => context.push(
                                AppRoutes.projectDetailPath(project.id),
                              ),
                            ),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys[PortfolioSection.skills],
                            child: SkillsSection(
                              skillGroups: bundle.skillGroups,
                            ),
                          ),
                          KeyedSubtree(
                            key: _sectionKeys[PortfolioSection.contact],
                            child: ContactSection(profile: bundle.profile),
                          ),
                          if (!isMobile)
                            _PortfolioFooter(
                              onNavigateSection: _scrollToSection,
                            )
                          else
                            const SizedBox(height: AppSpacing.gutterXl),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PortfolioFooter extends StatelessWidget {
  const _PortfolioFooter({required this.onNavigateSection});

  final ValueChanged<PortfolioSection> onNavigateSection;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: tokens.headerBackground,
            border: Border(top: BorderSide(color: tokens.glassBorder)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppBreakpoints.desktopContentMaxWidth,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterLg,
                  vertical: AppSpacing.gutterLg,
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.gutterMd,
                  runSpacing: AppSpacing.gutterSm,
                  children: [
                    Text(
                      'Abhishek Sanga · Flutter & Dart Portfolio',
                      style: AppTypography.bodySm(color: tokens.mutedText),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _FooterLink(
                          label: 'GitHub',
                          onTap: () =>
                              onNavigateSection(PortfolioSection.experience),
                        ),
                        const SizedBox(width: AppSpacing.gutterMd),
                        _FooterLink(
                          label: 'pub.dev',
                          onTap: () =>
                              onNavigateSection(PortfolioSection.projects),
                        ),
                        const SizedBox(width: AppSpacing.gutterMd),
                        _FooterLink(
                          label: 'LinkedIn',
                          onTap: () =>
                              onNavigateSection(PortfolioSection.contact),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatefulWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: AppTypography.labelMd(
            color: _hovering ? tokens.accentPrimary : tokens.mutedText,
          ),
        ),
      ),
    );
  }
}
