import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/ambient_glow_background.dart';
import '../../domain/entities/project_category.dart';
import '../bloc/portfolio_bloc.dart';
import '../bloc/portfolio_event.dart';
import '../bloc/portfolio_state.dart';
import '../widgets/contact_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/portfolio_header.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';

/// Dedicated route screen (`/experience`, `/projects`, `/skills`, `/contact`)
/// supporting direct URL navigation on web and deep linking on mobile.
class SectionPage extends StatelessWidget {
  const SectionPage({required this.section, super.key});

  final PortfolioSection section;

  void _navigateToSection(BuildContext context, PortfolioSection target) {
    context.read<PortfolioBloc>().add(SetActiveSection(target));
    switch (target) {
      case PortfolioSection.top:
        context.go(AppRoutes.home);
      case PortfolioSection.experience:
        context.go(AppRoutes.experience);
      case PortfolioSection.projects:
        context.go(AppRoutes.projects);
      case PortfolioSection.skills:
        context.go(AppRoutes.skills);
      case PortfolioSection.contact:
        context.go(AppRoutes.contact);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.portfolioTheme;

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
              final bundle = state.bundle;
              if (bundle == null) {
                return Center(
                  child: Text(
                    state.errorMessage ?? 'Unable to load section.',
                    style: AppTypography.bodyMd(color: tokens.primaryText),
                  ),
                );
              }

              return Column(
                children: [
                  PortfolioHeader(
                    profile: bundle.profile,
                    activeSection: section,
                    isMobileMenuOpen: state.isMobileMenuOpen,
                    showBackToPortfolio: true,
                    onBackPressed: () => context.go(AppRoutes.home),
                    onSectionSelected: (target) =>
                        _navigateToSection(context, target),
                    onToggleMobileMenu: () => context
                        .read<PortfolioBloc>()
                        .add(const ToggleMobileMenu()),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: switch (section) {
                        PortfolioSection.experience => ExperienceSection(
                            experiences: bundle.experiences,
                            expandedIds: state.expandedExperienceIds,
                            onToggleItem: (id) => context
                                .read<PortfolioBloc>()
                                .add(ToggleExperienceAccordion(id)),
                          ),
                        PortfolioSection.projects => ProjectsSection(
                            projects: state.filteredProjects,
                            selectedCategory: state.selectedCategory,
                            onCategorySelected: (cat) => context
                                .read<PortfolioBloc>()
                                .add(FilterProjects(cat)),
                            onInspectProject: (project) => context.push(
                              AppRoutes.projectDetailPath(project.id),
                            ),
                          ),
                        PortfolioSection.skills => SkillsSection(
                            skillGroups: bundle.skillGroups,
                          ),
                        PortfolioSection.contact => ContactSection(
                            profile: bundle.profile,
                          ),
                        PortfolioSection.top => const SizedBox.shrink(),
                      },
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
