class ResumeData {
  String fullName;
  String email;
  String phone;
  String address;
  String summary;
  List<Education> education;
  List<Experience> experience;
  List<Skill> skills;
  List<Project> projects;
  String profileImage;
  String template;

  ResumeData({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.summary = '',
    this.education = const [],
    this.experience = const [],
    this.skills = const [],
    this.projects = const [],
    this.profileImage = '',
    this.template = 'modern',
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'address': address,
      'summary': summary,
      'education': education.map((e) => e.toJson()).toList(),
      'experience': experience.map((e) => e.toJson()).toList(),
      'skills': skills.map((s) => s.toJson()).toList(),
      'projects': projects.map((p) => p.toJson()).toList(),
      'profileImage': profileImage,
      'template': template,
    };
  }

  factory ResumeData.fromJson(Map<String, dynamic> json) {
    return ResumeData(
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      summary: json['summary'] ?? '',
      education: (json['education'] as List?)
          ?.map((e) => Education.fromJson(e))
          .toList() ?? [],
      experience: (json['experience'] as List?)
          ?.map((e) => Experience.fromJson(e))
          .toList() ?? [],
      skills: (json['skills'] as List?)
          ?.map((s) => Skill.fromJson(s))
          .toList() ?? [],
      projects: (json['projects'] as List?)
          ?.map((p) => Project.fromJson(p))
          .toList() ?? [],
      profileImage: json['profileImage'] ?? '',
      template: json['template'] ?? 'modern',
    );
  }
}

class Education {
  String degree;
  String institution;
  String year;
  String gpa;

  Education({
    this.degree = '',
    this.institution = '',
    this.year = '',
    this.gpa = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'degree': degree,
      'institution': institution,
      'year': year,
      'gpa': gpa,
    };
  }

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json['degree'] ?? '',
      institution: json['institution'] ?? '',
      year: json['year'] ?? '',
      gpa: json['gpa'] ?? '',
    );
  }
}

class Experience {
  String title;
  String company;
  String duration;
  String description;

  Experience({
    this.title = '',
    this.company = '',
    this.duration = '',
    this.description = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'company': company,
      'duration': duration,
      'description': description,
    };
  }

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      title: json['title'] ?? '',
      company: json['company'] ?? '',
      duration: json['duration'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

class Skill {
  String name;
  int level;

  Skill({
    this.name = '',
    this.level = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'level': level,
    };
  }

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] ?? '',
      level: json['level'] ?? 0,
    );
  }
}

class Project {
  String name;
  String description;
  String technologies;
  String link;

  Project({
    this.name = '',
    this.description = '',
    this.technologies = '',
    this.link = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'technologies': technologies,
      'link': link,
    };
  }

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      technologies: json['technologies'] ?? '',
      link: json['link'] ?? '',
    );
  }
} 