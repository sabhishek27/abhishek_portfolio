import 'package:equatable/equatable.dart';

import '../../domain/entities/portfolio_bundle.dart';
import '../../domain/entities/project_category.dart';
import '../../domain/entities/project_item.dart';

enum PortfolioStatus { initial, loading, loaded, error }

class PortfolioState extends Equatable {
  const PortfolioState({
    this.status = PortfolioStatus.initial,
    this.bundle,
    this.selectedCategory = ProjectCategory.all,
    this.expandedExperienceIds = const {},
    this.activeSection = PortfolioSection.top,
    this.isMobileMenuOpen = false,
    this.errorMessage,
  });

  final PortfolioStatus status;
  final PortfolioBundle? bundle;
  final ProjectCategory selectedCategory;
  final Set<String> expandedExperienceIds;
  final PortfolioSection activeSection;
  final bool isMobileMenuOpen;
  final String? errorMessage;

  List<ProjectItem> get filteredProjects {
    final projects = bundle?.projects ?? const <ProjectItem>[];
    if (selectedCategory == ProjectCategory.all) {
      return projects;
    }
    return projects
        .where((project) => project.category == selectedCategory)
        .toList(growable: false);
  }

  ProjectItem? findProjectById(String id) {
    final projects = bundle?.projects ?? const <ProjectItem>[];
    for (final project in projects) {
      if (project.id == id) return project;
    }
    return null;
  }

  PortfolioState copyWith({
    PortfolioStatus? status,
    PortfolioBundle? bundle,
    ProjectCategory? selectedCategory,
    Set<String>? expandedExperienceIds,
    PortfolioSection? activeSection,
    bool? isMobileMenuOpen,
    String? errorMessage,
  }) {
    return PortfolioState(
      status: status ?? this.status,
      bundle: bundle ?? this.bundle,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      expandedExperienceIds:
          expandedExperienceIds ?? this.expandedExperienceIds,
      activeSection: activeSection ?? this.activeSection,
      isMobileMenuOpen: isMobileMenuOpen ?? this.isMobileMenuOpen,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        bundle,
        selectedCategory,
        expandedExperienceIds,
        activeSection,
        isMobileMenuOpen,
        errorMessage,
      ];
}
