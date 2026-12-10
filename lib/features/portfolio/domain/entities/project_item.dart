import 'package:equatable/equatable.dart';

import 'project_category.dart';

enum ProjectIconType {
  banking,
  incident,
  healthcare,
  logistics,
}

class ProjectItem extends Equatable {
  const ProjectItem({
    required this.id,
    required this.title,
    required this.domainLabel,
    required this.statusBadge,
    required this.meta,
    required this.shortDescription,
    required this.fullDescription,
    required this.metricsBanner,
    required this.stack,
    required this.highlights,
    required this.category,
    required this.iconType,
    this.usesSecondaryAccent = false,
  });

  final String id;
  final String title;
  final String domainLabel;
  final String statusBadge;
  final String meta;
  final String shortDescription;
  final String fullDescription;
  final String metricsBanner;
  final List<String> stack;
  final List<String> highlights;
  final ProjectCategory category;
  final ProjectIconType iconType;
  final bool usesSecondaryAccent;

  @override
  List<Object?> get props => [
        id,
        title,
        domainLabel,
        statusBadge,
        meta,
        shortDescription,
        fullDescription,
        metricsBanner,
        stack,
        highlights,
        category,
        iconType,
        usesSecondaryAccent,
      ];
}
