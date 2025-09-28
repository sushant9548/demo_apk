class Attendance {
  final String id;
  final String studentId;
  final String studentName;
  final String date;
  final String status; // Present, Absent, Late
  final String className;
  final String subject;

  Attendance({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.date,
    required this.status,
    required this.className,
    required this.subject,
  });

  // Factory constructor to create an Attendance from JSON
  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      id: json['id'] as String,
      studentId: json['studentId'] as String,
      studentName: json['studentName'] as String,
      date: json['date'] as String,
      status: json['status'] as String,
      className: json['className'] as String,
      subject: json['subject'] as String,
    );
  }

  // Method to convert an Attendance to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      'studentName': studentName,
      'date': date,
      'status': status,
      'className': className,
      'subject': subject,
    };
  }
}