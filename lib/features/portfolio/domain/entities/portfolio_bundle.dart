import 'package:equatable/equatable.dart';

import 'experience_item.dart';
import 'portfolio_profile.dart';
import 'project_item.dart';
import 'skill_group.dart';

class ContactMessage extends Equatable {
  const ContactMessage({
    required this.name,
    required this.email,
    required this.subject,
    required this.body,
  });

  final String name;
  final String email;
  final String subject;
  final String body;

  @override
  List<Object?> get props => [name, email, subject, body];
}

class PortfolioBundle extends Equatable {
  const PortfolioBundle({
    required this.profile,
    required this.experiences,
    required this.projects,
    required this.skillGroups,
  });

  final PortfolioProfile profile;
  final List<ExperienceItem> experiences;
  final List<ProjectItem> projects;
  final List<SkillGroup> skillGroups;

  @override
  List<Object?> get props => [profile, experiences, projects, skillGroups];
}
