// resume_model.dart

class ResumeModel {
  final String name;
  final String phone;
  final String email;
  final String twitter;
  final String address;
  final String summary;
  final List<String> skills;
  final List<Project> projects;

  ResumeModel({
    required this.name,
    required this.phone,
    required this.email,
    required this.twitter,
    required this.address,
    required this.summary,
    required this.skills,
    required this.projects,
  });

  factory ResumeModel.fromJson(Map<String, dynamic> json){ 
    return ResumeModel(
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      twitter: json['twitter'] ?? '',
      address: json['address'] ?? '',
      summary: json['summary'] ?? '',
      skills: json['skills'] != null
          ? List<String>.from(json['skills'])
          : [],
      projects: json['projects'] != null
          ? List<Project>.from(
              (json['projects'] as List).map((p) => Project.fromJson(p)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'twitter': twitter,
      'address': address,
      'summary': summary,
      'skills': skills,
      'projects': projects.map((p) => p.toJson()).toList(),
    };
  }
}

class Project {
  final String title;
  final String description;
  final String startDate;
  final String endDate;

  Project({
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'startDate': startDate,
      'endDate': endDate,
    };
  }
}
