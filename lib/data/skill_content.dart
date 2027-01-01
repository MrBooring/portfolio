import 'models/skill_category.dart';

abstract final class SkillContent {
  static const List<SkillCategory> categories = [
    SkillCategory('Languages', ['Dart', 'Java']),
    SkillCategory('Mobile development', [
      'Flutter',
      'Android',
      'iOS',
      'Responsive UI',
    ]),
    SkillCategory('Architecture', [
      'MVVM',
      'Feature-based architecture',
      'Reusable components',
    ]),
    SkillCategory('State management', ['Riverpod', 'GetX']),
    SkillCategory('Backend & APIs', [
      'REST APIs',
      'Dio',
      'Firebase',
      'Spring Boot (foundational)',
      'Payment gateway integration',
    ]),
    SkillCategory('Tools & platforms', [
      'Git',
      'GitHub',
      'Linux',
      'Postman',
      'Azure DevOps',
      'AWS (foundational)',
    ]),
  ];
}
