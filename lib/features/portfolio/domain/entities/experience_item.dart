import 'package:equatable/equatable.dart';

class ExperienceItem extends Equatable {
  const ExperienceItem({
    required this.id,
    required this.roleTitle,
    required this.company,
    required this.period,
    required this.location,
    required this.description,
    required this.tags,
    this.defaultExpanded = false,
  });

  final String id;
  final String roleTitle;
  final String company;
  final String period;
  final String location;
  final String description;
  final List<String> tags;
  final bool defaultExpanded;

  String get fullHeading => '$roleTitle · $company';

  @override
  List<Object?> get props => [
        id,
        roleTitle,
        company,
        period,
        location,
        description,
        tags,
        defaultExpanded,
      ];
}
