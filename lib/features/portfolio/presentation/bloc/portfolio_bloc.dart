import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/usecases/get_portfolio_data.dart';
import 'portfolio_event.dart';
import 'portfolio_state.dart';

/// Coordinates portfolio loading, project filtering, accordion state,
/// and responsive navigation UI state.
class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  PortfolioBloc({required this._getPortfolioData})
      : super(const PortfolioState()) {
    on<LoadPortfolio>(_onLoadPortfolio);
    on<FilterProjects>(_onFilterProjects);
    on<ToggleExperienceAccordion>(_onToggleExperienceAccordion);
    on<SetActiveSection>(_onSetActiveSection);
    on<ToggleMobileMenu>(_onToggleMobileMenu);
  }

  final GetPortfolioData _getPortfolioData;

  Future<void> _onLoadPortfolio(
    LoadPortfolio event,
    Emitter<PortfolioState> emit,
  ) async {
    emit(state.copyWith(status: PortfolioStatus.loading));
    final result = await _getPortfolioData();
    switch (result) {
      case Success(:final data):
        final defaults = data.experiences
            .where((item) => item.defaultExpanded)
            .map((item) => item.id)
            .toSet();
        emit(
          state.copyWith(
            status: PortfolioStatus.loaded,
            bundle: data,
            expandedExperienceIds: defaults,
          ),
        );
      case ResultFailure(:final failure):
        emit(
          state.copyWith(
            status: PortfolioStatus.error,
            errorMessage: failure.message,
          ),
        );
    }
  }

  void _onFilterProjects(
    FilterProjects event,
    Emitter<PortfolioState> emit,
  ) {
    emit(state.copyWith(selectedCategory: event.category));
  }

  void _onToggleExperienceAccordion(
    ToggleExperienceAccordion event,
    Emitter<PortfolioState> emit,
  ) {
    final updated = Set<String>.from(state.expandedExperienceIds);
    if (updated.contains(event.experienceId)) {
      updated.remove(event.experienceId);
    } else {
      updated.add(event.experienceId);
    }
    emit(state.copyWith(expandedExperienceIds: updated));
  }

  void _onSetActiveSection(
    SetActiveSection event,
    Emitter<PortfolioState> emit,
  ) {
    emit(
      state.copyWith(
        activeSection: event.section,
        isMobileMenuOpen: false,
      ),
    );
  }

  void _onToggleMobileMenu(
    ToggleMobileMenu event,
    Emitter<PortfolioState> emit,
  ) {
    final nextOpen = event.isOpen ?? !state.isMobileMenuOpen;
    emit(state.copyWith(isMobileMenuOpen: nextOpen));
  }
}
