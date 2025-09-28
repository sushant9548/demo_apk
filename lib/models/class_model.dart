class ClassModel {
  final String id;
  final String name;
  final String section;
  final String classTeacher;
  final int strength;
  final List<String> subjects;

  ClassModel({
    required this.id,
    required this.name,
    required this.section,
    required this.classTeacher,
    required this.strength,
    required this.subjects,
  });

  // Factory constructor to create a ClassModel from JSON
  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'] as String,
      name: json['name'] as String,
      section: json['section'] as String,
      classTeacher: json['classTeacher'] as String,
      strength: json['strength'] as int,
      subjects: List<String>.from(json['subjects'] as List),
    );
  }

  // Method to convert a ClassModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'section': section,
      'classTeacher': classTeacher,
      'strength': strength,
      'subjects': subjects,
    };
  }
}