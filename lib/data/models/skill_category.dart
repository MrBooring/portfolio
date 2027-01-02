class SkillCategory {
  const SkillCategory(this.name, this.skills);

  factory SkillCategory.fromJson(Map<String, dynamic> json) => SkillCategory(
        json['name'] as String,
        List<String>.from(json['skills'] as List),
      );

  final String name;
  final List<String> skills;
}
