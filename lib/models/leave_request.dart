class LeaveRequest {
  final String id;
  final String teacherId;
  final String teacherName;
  final String leaveType;
  final DateTime startDate;
  final DateTime endDate;
  final int numberOfDays;
  final String reason;
  final String status; // Pending, Approved, Rejected
  final DateTime appliedDate;

  LeaveRequest({
    required this.id,
    required this.teacherId,
    required this.teacherName,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.numberOfDays,
    required this.reason,
    required this.status,
    required this.appliedDate,
  });

  // Factory constructor to create a LeaveRequest from JSON
  factory LeaveRequest.fromJson(Map<String, dynamic> json) {
    return LeaveRequest(
      id: json['id'] as String,
      teacherId: json['teacherId'] as String,
      teacherName: json['teacherName'] as String,
      leaveType: json['leaveType'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      numberOfDays: json['numberOfDays'] as int,
      reason: json['reason'] as String,
      status: json['status'] as String,
      appliedDate: DateTime.parse(json['appliedDate'] as String),
    );
  }

  // Method to convert a LeaveRequest to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'leaveType': leaveType,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'numberOfDays': numberOfDays,
      'reason': reason,
      'status': status,
      'appliedDate': appliedDate.toIso8601String(),
    };
  }
}