class Homework {
  final String id;
  final String title;
  final String description;
  final String subject;
  final String className;
  final String assignedBy;
  final DateTime assignedDate;
  final DateTime dueDate;
  final String attachmentUrl;

  Homework({
    required this.id,
    required this.title,
    required this.description,
    required this.subject,
    required this.className,
    required this.assignedBy,
    required this.assignedDate,
    required this.dueDate,
    required this.attachmentUrl,
  });

  // Factory constructor to create a Homework from JSON
  factory Homework.fromJson(Map<String, dynamic> json) {
    return Homework(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      subject: json['subject'] as String,
      className: json['className'] as String,
      assignedBy: json['assignedBy'] as String,
      assignedDate: DateTime.parse(json['assignedDate'] as String),
      dueDate: DateTime.parse(json['dueDate'] as String),
      attachmentUrl: json['attachmentUrl'] as String,
    );
  }

  // Method to convert a Homework to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'subject': subject,
      'className': className,
      'assignedBy': assignedBy,
      'assignedDate': assignedDate.toIso8601String(),
      'dueDate': dueDate.toIso8601String(),
      'attachmentUrl': attachmentUrl,
    };
  }
}