class Payroll {
  final String id;
  final String teacherId;
  final String teacherName;
  final String employeeId;
  final String designation;
  final double basicSalary;
  final double allowances;
  final double deductions;
  final double netSalary;
  final String month;
  final int year;
  final String status; // Paid, Pending

  Payroll({
    required this.id,
    required this.teacherId,
    required this.teacherName,
    required this.employeeId,
    required this.designation,
    required this.basicSalary,
    required this.allowances,
    required this.deductions,
    required this.netSalary,
    required this.month,
    required this.year,
    required this.status,
  });

  // Factory constructor to create a Payroll from JSON
  factory Payroll.fromJson(Map<String, dynamic> json) {
    return Payroll(
      id: json['id'] as String,
      teacherId: json['teacherId'] as String,
      teacherName: json['teacherName'] as String,
      employeeId: json['employeeId'] as String,
      designation: json['designation'] as String,
      basicSalary: (json['basicSalary'] as num).toDouble(),
      allowances: (json['allowances'] as num).toDouble(),
      deductions: (json['deductions'] as num).toDouble(),
      netSalary: (json['netSalary'] as num).toDouble(),
      month: json['month'] as String,
      year: json['year'] as int,
      status: json['status'] as String,
    );
  }

  // Method to convert a Payroll to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teacherId': teacherId,
      'teacherName': teacherName,
      'employeeId': employeeId,
      'designation': designation,
      'basicSalary': basicSalary,
      'allowances': allowances,
      'deductions': deductions,
      'netSalary': netSalary,
      'month': month,
      'year': year,
      'status': status,
    };
  }
}