import 'package:abhishek_portfolio/core/utils/result.dart';
import 'package:abhishek_portfolio/features/portfolio/data/datasources/portfolio_local_datasource.dart';
import 'package:abhishek_portfolio/features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'package:abhishek_portfolio/features/portfolio/domain/entities/portfolio_bundle.dart';
import 'package:abhishek_portfolio/features/portfolio/domain/entities/project_category.dart';
import 'package:abhishek_portfolio/features/portfolio/domain/repositories/portfolio_repository.dart';
import 'package:abhishek_portfolio/features/portfolio/domain/usecases/get_portfolio_data.dart';
import 'package:abhishek_portfolio/features/portfolio/presentation/bloc/portfolio_bloc.dart';
import 'package:abhishek_portfolio/features/portfolio/presentation/bloc/portfolio_event.dart';
import 'package:abhishek_portfolio/features/portfolio/presentation/bloc/portfolio_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

class _FailingPortfolioRepository implements PortfolioRepository {
  @override
  Future<Result<PortfolioBundle>> getPortfolioData() async {
    return const ResultFailure(Failure('Network error'));
  }

  @override
  Future<Result<String>> submitContactMessage(ContactMessage message) async {
    return const ResultFailure(Failure('Send error'));
  }
}

void main() {
  late GetPortfolioData getPortfolioData;

  setUp(() {
    const dataSource = PortfolioLocalDataSourceImpl();
    const repository = PortfolioRepositoryImpl(dataSource);
    getPortfolioData = GetPortfolioData(repository);
  });

  group('PortfolioBloc', () {
    test('initial state has PortfolioStatus.initial', () {
      final bloc = PortfolioBloc(getPortfolioData: getPortfolioData);
      expect(bloc.state.status, PortfolioStatus.initial);
      expect(bloc.state.selectedCategory, ProjectCategory.all);
    });

    blocTest<PortfolioBloc, PortfolioState>(
      'emits loading then loaded with default expanded Accenture item',
      build: () => PortfolioBloc(getPortfolioData: getPortfolioData),
      act: (bloc) => bloc.add(const LoadPortfolio()),
      expect: () => [
        const PortfolioState(status: PortfolioStatus.loading),
        isA<PortfolioState>()
            .having((s) => s.status, 'status', PortfolioStatus.loaded)
            .having((s) => s.bundle?.projects.length, 'projects length', 4)
            .having(
              (s) => s.expandedExperienceIds,
              'default expanded',
              {'accenture'},
            ),
      ],
    );

    blocTest<PortfolioBloc, PortfolioState>(
      'emits error when repository fails',
      build: () => PortfolioBloc(
        getPortfolioData: GetPortfolioData(_FailingPortfolioRepository()),
      ),
      act: (bloc) => bloc.add(const LoadPortfolio()),
      expect: () => [
        const PortfolioState(status: PortfolioStatus.loading),
        const PortfolioState(
          status: PortfolioStatus.error,
          errorMessage: 'Network error',
        ),
      ],
    );

    blocTest<PortfolioBloc, PortfolioState>(
      'filters projects by category and toggles experience accordions',
      build: () => PortfolioBloc(getPortfolioData: getPortfolioData),
      act: (bloc) async {
        bloc.add(const LoadPortfolio());
        await Future<void>.delayed(Duration.zero);
        bloc
          ..add(const FilterProjects(ProjectCategory.fintech))
          ..add(const ToggleExperienceAccordion('thrymr'))
          ..add(const ToggleExperienceAccordion('accenture'));
      },
      verify: (bloc) {
        expect(bloc.state.selectedCategory, ProjectCategory.fintech);
        expect(bloc.state.filteredProjects.length, 1);
        expect(
          bloc.state.filteredProjects.first.id,
          'intesa-sanpaolo',
        );
        expect(bloc.state.expandedExperienceIds, {'thrymr'});
      },
    );
  });
}
