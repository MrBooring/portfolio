import 'experience.dart';
import 'project.dart';
import 'skill_category.dart';

typedef Json = Map<String, dynamic>;

List<T> _list<T>(Object? value, T Function(Json) parse) =>
    [for (final item in value! as List) parse(item as Json)];

/// Everything the site says, as loaded from one document.
class PortfolioData {
  PortfolioData.fromJson(Json json)
      : profile = Profile.fromJson(json['profile'] as Json),
        impact = Impact.fromJson(json['impact'] as Json),
        experience = _list(json['experience'], Experience.fromJson),
        featuredProjects = _list(json['featuredProjects'], Project.fromJson),
        otherProjects = _list(json['otherProjects'], Project.fromJson),
        skills = _list(json['skills'], SkillCategory.fromJson),
        education = Education.fromJson(json['education'] as Json),
        contactTitle = json['contactTitle'] as String;

  final Profile profile;
  final Impact impact;

  /// Newest first.
  final List<Experience> experience;
  final List<Project> featuredProjects;
  final List<Project> otherProjects;
  final List<SkillCategory> skills;
  final Education education;
  final String contactTitle;
}

class Profile {
  Profile.fromJson(Json json)
      : name = json['name'] as String,
        title = json['title'] as String,
        headline = json['headline'] as String,
        summary = json['summary'] as String,
        email = json['email'] as String,
        linkedInUrl = json['linkedInUrl'] as String,
        gitHubUrl = json['gitHubUrl'] as String,
        resumeFile = json['resumeFile'] as String,
        supportUrl = json['supportUrl'] as String? ?? '',
        aboutTitle = json['aboutTitle'] as String,
        aboutIntro = json['aboutIntro'] as String,
        aboutBody = json['aboutBody'] as String,
        backendNote = json['backendNote'] as String,
        domains = List<String>.from(json['domains'] as List),
        yearsOfExperience = json['yearsOfExperience'] as int,
        highlights = _list(json['highlights'], Highlight.fromJson);

  final String name;
  final String title;
  final String headline;
  final String summary;
  final String email;
  final String linkedInUrl;
  final String gitHubUrl;

  /// Razorpay Payment Page. Empty hides the button.
  final String supportUrl;

  /// Served from the web folder. Has no phone number or address.
  final String resumeFile;
  final String aboutTitle;
  final String aboutIntro;
  final String aboutBody;
  final String backendNote;
  final List<String> domains;
  final int yearsOfExperience;
  final List<Highlight> highlights;
}

class Highlight {
  Highlight.fromJson(Json json)
      : title = json['title'] as String,
        caption = json['caption'] as String;

  final String title;
  final String caption;
}

class Impact {
  Impact.fromJson(Json json)
      : slowMs = json['slowMs'] as int,
        fastMs = json['fastMs'] as int,
        raceTitle = json['raceTitle'] as String,
        raceCaption = json['raceCaption'] as String,
        metrics = _list(json['metrics'], Metric.fromJson);

  final int slowMs;
  final int fastMs;
  final String raceTitle;
  final String raceCaption;
  final List<Metric> metrics;
}

/// A figure that counts from [from] to [to], or a fixed [text].
class Metric {
  Metric.fromJson(Json json)
      : from = json['from'] as int? ?? 0,
        to = json['to'] as int? ?? 0,
        suffix = json['suffix'] as String? ?? '',
        text = json['text'] as String?,
        link = json['link'] as String?,
        caption = json['caption'] as String;

  final int from;
  final int to;
  final String suffix;
  final String? text;
  final String? link;
  final String caption;
}

class Education {
  Education.fromJson(Json json)
      : degree = json['degree'] as String,
        college = json['college'] as String,
        studyYears = json['studyYears'] as String;

  final String degree;
  final String college;
  final String studyYears;
}
