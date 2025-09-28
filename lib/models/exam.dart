class Exam {
  final String id;
  final String title;
  final String subject;
  final String className;
  final DateTime examDate;
  final String examType; // MCQ, Subjective, Practical
  final int totalMarks;
  final int duration; // in minutes

  Exam({
    required this.id,
    required this.title,
    required this.subject,
    required this.className,
    required this.examDate,
    required this.examType,
    required this.totalMarks,
    required this.duration,
  });

  // Factory constructor to create an Exam from JSON
  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'] as String,
      title: json['title'] as String,
      subject: json['subject'] as String,
      className: json['className'] as String,
      examDate: DateTime.parse(json['examDate'] as String),
      examType: json['examType'] as String,
      totalMarks: json['totalMarks'] as int,
      duration: json['duration'] as int,
    );
  }

  // Method to convert an Exam to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subject': subject,
      'className': className,
      'examDate': examDate.toIso8601String(),
      'examType': examType,
      'totalMarks': totalMarks,
      'duration': duration,
    };
  }
}