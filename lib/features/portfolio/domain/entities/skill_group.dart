import 'package:equatable/equatable.dart';

class SkillGroup extends Equatable {
  const SkillGroup({
    required this.id,
    required this.title,
    required this.proficiency,
    required this.skills,
  });

  final String id;
  final String title;
  final double proficiency;
  final List<String> skills;

  String get percentageLabel => '${(proficiency * 100).round()}%';

  @override
  List<Object?> get props => [id, title, proficiency, skills];
}
