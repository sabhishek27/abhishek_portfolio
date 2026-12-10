import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/portfolio/domain/entities/project_category.dart';
import '../../features/portfolio/presentation/pages/portfolio_page.dart';
import '../../features/portfolio/presentation/pages/project_detail_page.dart';
import '../../features/portfolio/presentation/pages/section_page.dart';
import 'app_routes.dart';

/// Declarative [GoRouter] configuration supporting deep-linked sections,
/// full portfolio scrolling, and modal project detail pages across web & mobile.
GoRouter createAppRouter({
  GlobalKey<NavigatorState>? navigatorKey,
  String initialLocation = AppRoutes.home,
}) {
  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) {
          final section = PortfolioSection.fromQuery(
            state.uri.queryParameters['section'],
          );
          return PortfolioPage(initialSection: section);
        },
        routes: [
          GoRoute(
            path: 'projects/:id',
            name: 'project-detail',
            pageBuilder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return CustomTransitionPage<void>(
                key: state.pageKey,
                opaque: false,
                barrierDismissible: true,
                barrierColor: Colors.black54,
                transitionDuration: const Duration(milliseconds: 220),
                reverseTransitionDuration: const Duration(milliseconds: 180),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                  final curved = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  );
                  return FadeTransition(
                    opacity: curved,
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
                      child: child,
                    ),
                  );
                },
                child: ProjectDetailPage(projectId: id),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.experience,
        name: 'experience',
        builder: (context, state) => const SectionPage(
          section: PortfolioSection.experience,
        ),
      ),
      GoRoute(
        path: AppRoutes.projects,
        name: 'projects',
        builder: (context, state) => const SectionPage(
          section: PortfolioSection.projects,
        ),
      ),
      GoRoute(
        path: AppRoutes.skills,
        name: 'skills',
        builder: (context, state) => const SectionPage(
          section: PortfolioSection.skills,
        ),
      ),
      GoRoute(
        path: AppRoutes.contact,
        name: 'contact',
        builder: (context, state) => const SectionPage(
          section: PortfolioSection.contact,
        ),
      ),
    ],
    errorBuilder: (context, state) => PortfolioPage(
      initialSection: PortfolioSection.top,
    ),
  );
}
