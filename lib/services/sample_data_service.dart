class SampleDataService {
  // Sample student data
  static final List<Map<String, dynamic>> students = [
    {
      'id': '1',
      'name': 'Aarav Patel',
      'className': '10th Grade',
      'rollNumber': '1001',
      'email': 'aarav.patel@example.com',
      'phone': '+91 98765 43210',
      'address': '123, MG Road, Mumbai',
      'fatherName': 'Rajesh Patel',
      'motherName': 'Sunita Patel',
      'dateOfBirth': '2008-05-15',
      'admissionDate': '2020-06-01',
      'profileImage': '',
    },
    {
      'id': '2',
      'name': 'Aditi Sharma',
      'className': '9th Grade',
      'rollNumber': '9002',
      'email': 'aditi.sharma@example.com',
      'phone': '+91 98765 43211',
      'address': '456, Park Street, Delhi',
      'fatherName': 'Vikram Sharma',
      'motherName': 'Pooja Sharma',
      'dateOfBirth': '2009-08-22',
      'admissionDate': '2021-06-01',
      'profileImage': '',
    },
    {
      'id': '3',
      'name': 'Rohan Kumar',
      'className': '11th Grade',
      'rollNumber': '11003',
      'email': 'rohan.kumar@example.com',
      'phone': '+91 98765 43212',
      'address': '789, Brigade Road, Bangalore',
      'fatherName': 'Anil Kumar',
      'motherName': 'Sneha Kumar',
      'dateOfBirth': '2007-03-10',
      'admissionDate': '2019-06-01',
      'profileImage': '',
    },
  ];

  // Sample teacher data
  static final List<Map<String, dynamic>> teachers = [
    {
      'id': '1',
      'name': 'Dr. Priya Desai',
      'email': 'priya.desai@school.com',
      'phone': '+91 98765 43213',
      'subject': 'Mathematics',
      'qualification': 'PhD in Mathematics',
      'experience': '10 years',
      'joiningDate': '2015-07-01',
      'profileImage': '',
    },
    {
      'id': '2',
      'name': 'Mr. Rajiv Mehta',
      'email': 'rajiv.mehta@school.com',
      'phone': '+91 98765 43214',
      'subject': 'Science',
      'qualification': 'M.Sc. in Physics',
      'experience': '8 years',
      'joiningDate': '2017-06-01',
      'profileImage': '',
    },
    {
      'id': '3',
      'name': 'Ms. Anjali Verma',
      'email': 'anjali.verma@school.com',
      'phone': '+91 98765 43215',
      'subject': 'English',
      'qualification': 'M.A. in English',
      'experience': '6 years',
      'joiningDate': '2019-06-01',
      'profileImage': '',
    },
  ];

  // Sample classes data
  static final List<Map<String, dynamic>> classes = [
    {
      'id': '1',
      'name': '10th Grade A',
      'section': 'A',
      'strength': 35,
      'classTeacher': 'Dr. Priya Desai',
    },
    {
      'id': '2',
      'name': '9th Grade B',
      'section': 'B',
      'strength': 32,
      'classTeacher': 'Mr. Rajiv Mehta',
    },
    {
      'id': '3',
      'name': '11th Grade C',
      'section': 'C',
      'strength': 28,
      'classTeacher': 'Ms. Anjali Verma',
    },
  ];

  // Sample fee structures
  static final List<Map<String, dynamic>> feeStructures = [
    {
      'id': '1',
      'className': '10th Grade',
      'tuitionFee': 15000.0,
      'transportFee': 8000.0,
      'examinationFee': 2000.0,
      'computerFee': 3000.0,
      'miscellaneousFee': 2000.0,
      'totalFee': 30000.0,
    },
    {
      'id': '2',
      'className': '9th Grade',
      'tuitionFee': 14000.0,
      'transportFee': 8000.0,
      'examinationFee': 2000.0,
      'computerFee': 3000.0,
      'miscellaneousFee': 2000.0,
      'totalFee': 29000.0,
    },
  ];

  // Sample homework
  static final List<Map<String, dynamic>> homeworkList = [
    {
      'id': '1',
      'title': 'Mathematics Assignment',
      'description': 'Complete exercises 1-10 from chapter 5',
      'subject': 'Mathematics',
      'className': '10th Grade A',
      'assignedBy': 'Dr. Priya Desai',
      'assignedDate': '2025-09-25',
      'dueDate': '2025-09-30',
      'attachmentUrl': '',
    },
    {
      'id': '2',
      'title': 'Science Project',
      'description': 'Prepare a project on renewable energy sources',
      'subject': 'Science',
      'className': '9th Grade B',
      'assignedBy': 'Mr. Rajiv Mehta',
      'assignedDate': '2025-09-20',
      'dueDate': '2025-10-05',
      'attachmentUrl': '',
    },
  ];

  // Get all students
  static List<Map<String, dynamic>> getAllStudents() {
    return students;
  }

  // Get student by ID
  static Map<String, dynamic>? getStudentById(String id) {
    try {
      return students.firstWhere((student) => student['id'] == id);
    } catch (e) {
      return null;
    }
  }

  // Get all teachers
  static List<Map<String, dynamic>> getAllTeachers() {
    return teachers;
  }

  // Get teacher by ID
  static Map<String, dynamic>? getTeacherById(String id) {
    try {
      return teachers.firstWhere((teacher) => teacher['id'] == id);
    } catch (e) {
      return null;
    }
  }

  // Get all classes
  static List<Map<String, dynamic>> getAllClasses() {
    return classes;
  }

  // Get class by ID
  static Map<String, dynamic>? getClassById(String id) {
    try {
      return classes.firstWhere((classItem) => classItem['id'] == id);
    } catch (e) {
      return null;
    }
  }

  // Get all fee structures
  static List<Map<String, dynamic>> getAllFeeStructures() {
    return feeStructures;
  }

  // Get fee structure by class
  static Map<String, dynamic>? getFeeStructureByClass(String className) {
    try {
      return feeStructures.firstWhere((fee) => fee['className'] == className);
    } catch (e) {
      return null;
    }
  }

  // Get all homework
  static List<Map<String, dynamic>> getAllHomework() {
    return homeworkList;
  }

  // Get homework by ID
  static Map<String, dynamic>? getHomeworkById(String id) {
    try {
      return homeworkList.firstWhere((homework) => homework['id'] == id);
    } catch (e) {
      return null;
    }
  }
}