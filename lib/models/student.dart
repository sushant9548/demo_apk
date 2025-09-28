class Student {
  final String id;
  final String name;
  final String className;
  final String rollNumber;
  final String email;
  final String phone;
  final String address;
  final String fatherName;
  final String motherName;
  final String dateOfBirth;
  final String admissionDate;
  final String profileImage;

  Student({
    required this.id,
    required this.name,
    required this.className,
    required this.rollNumber,
    required this.email,
    required this.phone,
    required this.address,
    required this.fatherName,
    required this.motherName,
    required this.dateOfBirth,
    required this.admissionDate,
    required this.profileImage,
  });

  // Factory constructor to create a Student from JSON
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      className: json['className'] as String,
      rollNumber: json['rollNumber'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String,
      fatherName: json['fatherName'] as String,
      motherName: json['motherName'] as String,
      dateOfBirth: json['dateOfBirth'] as String,
      admissionDate: json['admissionDate'] as String,
      profileImage: json['profileImage'] as String,
    );
  }

  // Method to convert a Student to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'className': className,
      'rollNumber': rollNumber,
      'email': email,
      'phone': phone,
      'address': address,
      'fatherName': fatherName,
      'motherName': motherName,
      'dateOfBirth': dateOfBirth,
      'admissionDate': admissionDate,
      'profileImage': profileImage,
    };
  }
}