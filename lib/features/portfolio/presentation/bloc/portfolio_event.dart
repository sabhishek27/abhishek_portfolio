import 'package:equatable/equatable.dart';

import '../../domain/entities/project_category.dart';

sealed class PortfolioEvent extends Equatable {
  const PortfolioEvent();

  @override
  List<Object?> get props => [];
}

final class LoadPortfolio extends PortfolioEvent {
  const LoadPortfolio();
}

final class FilterProjects extends PortfolioEvent {
  const FilterProjects(this.category);

  final ProjectCategory category;

  @override
  List<Object?> get props => [category];
}

final class ToggleExperienceAccordion extends PortfolioEvent {
  const ToggleExperienceAccordion(this.experienceId);

  final String experienceId;

  @override
  List<Object?> get props => [experienceId];
}

final class SetActiveSection extends PortfolioEvent {
  const SetActiveSection(this.section);

  final PortfolioSection section;

  @override
  List<Object?> get props => [section];
}

final class ToggleMobileMenu extends PortfolioEvent {
  const ToggleMobileMenu([this.isOpen]);

  final bool? isOpen;

  @override
  List<Object?> get props => [isOpen];
}
