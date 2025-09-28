class Teacher {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String subject;
  final String qualification;
  final String experience;
  final String joiningDate;
  final String profileImage;

  Teacher({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.subject,
    required this.qualification,
    required this.experience,
    required this.joiningDate,
    required this.profileImage,
  });

  // Factory constructor to create a Teacher from JSON
  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      subject: json['subject'] as String,
      qualification: json['qualification'] as String,
      experience: json['experience'] as String,
      joiningDate: json['joiningDate'] as String,
      profileImage: json['profileImage'] as String,
    );
  }

  // Method to convert a Teacher to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'subject': subject,
      'qualification': qualification,
      'experience': experience,
      'joiningDate': joiningDate,
      'profileImage': profileImage,
    };
  }
}