import 'package:flutter_test/flutter_test.dart';
import 'package:demo_apk/models/class_model.dart';
import 'package:demo_apk/models/fee_structure.dart';
import 'package:demo_apk/models/homework.dart';

void main() {
  group('Data Models', () {
    test('ClassModel can be created with all required fields', () {
      final classModel = ClassModel(
        id: '1',
        name: 'Class 10',
        section: 'A',
        classTeacher: 'Dr. Priya Desai',
        strength: 35,
        subjects: ['Mathematics', 'Science', 'English'],
      );

      expect(classModel.id, '1');
      expect(classModel.name, 'Class 10');
      expect(classModel.section, 'A');
      expect(classModel.classTeacher, 'Dr. Priya Desai');
      expect(classModel.strength, 35);
      expect(classModel.subjects.length, 3);
    });

    test('ClassModel can be created from JSON', () {
      final json = {
        'id': '2',
        'name': 'Class 9',
        'section': 'B',
        'classTeacher': 'Mr. Rajiv Mehta',
        'strength': 32,
        'subjects': ['Mathematics', 'Science', 'English', 'Social Studies'],
      };

      final classModel = ClassModel.fromJson(json);

      expect(classModel.id, '2');
      expect(classModel.name, 'Class 9');
      expect(classModel.section, 'B');
      expect(classModel.classTeacher, 'Mr. Rajiv Mehta');
      expect(classModel.strength, 32);
      expect(classModel.subjects.length, 4);
    });

    test('ClassModel can be converted to JSON', () {
      final classModel = ClassModel(
        id: '3',
        name: 'Class 11',
        section: 'C',
        classTeacher: 'Ms. Anjali Verma',
        strength: 28,
        subjects: ['Physics', 'Chemistry', 'Mathematics'],
      );

      final json = classModel.toJson();

      expect(json['id'], '3');
      expect(json['name'], 'Class 11');
      expect(json['section'], 'C');
      expect(json['classTeacher'], 'Ms. Anjali Verma');
      expect(json['strength'], 28);
      expect((json['subjects'] as List).length, 3);
    });

    test('FeeStructure can be created with all required fields', () {
      final feeStructure = FeeStructure(
        id: '1',
        className: 'Class 10',
        tuitionFee: 15000.0,
        transportFee: 8000.0,
        examinationFee: 2000.0,
        computerFee: 3000.0,
        miscellaneousFee: 2000.0,
        totalFee: 30000.0,
      );

      expect(feeStructure.id, '1');
      expect(feeStructure.className, 'Class 10');
      expect(feeStructure.tuitionFee, 15000.0);
      expect(feeStructure.transportFee, 8000.0);
      expect(feeStructure.examinationFee, 2000.0);
      expect(feeStructure.computerFee, 3000.0);
      expect(feeStructure.miscellaneousFee, 2000.0);
      expect(feeStructure.totalFee, 30000.0);
    });

    test('FeeStructure can be created from JSON', () {
      final json = {
        'id': '2',
        'className': 'Class 9',
        'tuitionFee': 14000,
        'transportFee': 8000,
        'examinationFee': 2000,
        'computerFee': 3000,
        'miscellaneousFee': 2000,
        'totalFee': 29000,
      };

      final feeStructure = FeeStructure.fromJson(json);

      expect(feeStructure.id, '2');
      expect(feeStructure.className, 'Class 9');
      expect(feeStructure.tuitionFee, 14000.0);
      expect(feeStructure.transportFee, 8000.0);
      expect(feeStructure.examinationFee, 2000.0);
      expect(feeStructure.computerFee, 3000.0);
      expect(feeStructure.miscellaneousFee, 2000.0);
      expect(feeStructure.totalFee, 29000.0);
    });

    test('FeeStructure can be converted to JSON', () {
      final feeStructure = FeeStructure(
        id: '3',
        className: 'Class 11',
        tuitionFee: 18000.0,
        transportFee: 8000.0,
        examinationFee: 2500.0,
        computerFee: 4000.0,
        miscellaneousFee: 2500.0,
        totalFee: 35000.0,
      );

      final json = feeStructure.toJson();

      expect(json['id'], '3');
      expect(json['className'], 'Class 11');
      expect(json['tuitionFee'], 18000.0);
      expect(json['transportFee'], 8000.0);
      expect(json['examinationFee'], 2500.0);
      expect(json['computerFee'], 4000.0);
      expect(json['miscellaneousFee'], 2500.0);
      expect(json['totalFee'], 35000.0);
    });

    test('Homework can be created with all required fields', () {
      final homework = Homework(
        id: '1',
        title: 'Mathematics Assignment',
        description: 'Complete exercises 1-10',
        subject: 'Mathematics',
        className: 'Class 10A',
        assignedBy: 'Dr. Priya Desai',
        assignedDate: DateTime(2025, 9, 25),
        dueDate: DateTime(2025, 9, 30),
        attachmentUrl: 'https://example.com/math_assignment.pdf',
      );

      expect(homework.id, '1');
      expect(homework.title, 'Mathematics Assignment');
      expect(homework.description, 'Complete exercises 1-10');
      expect(homework.subject, 'Mathematics');
      expect(homework.className, 'Class 10A');
      expect(homework.assignedBy, 'Dr. Priya Desai');
      expect(homework.assignedDate, DateTime(2025, 9, 25));
      expect(homework.dueDate, DateTime(2025, 9, 30));
      expect(homework.attachmentUrl, 'https://example.com/math_assignment.pdf');
    });

    test('Homework can be created from JSON', () {
      final json = {
        'id': '2',
        'title': 'Science Project',
        'description': 'Prepare project on renewable energy',
        'subject': 'Science',
        'className': 'Class 9B',
        'assignedBy': 'Mr. Rajiv Mehta',
        'assignedDate': '2025-09-20T00:00:00.000',
        'dueDate': '2025-10-05T00:00:00.000',
        'attachmentUrl': 'https://example.com/science_project.pdf',
      };

      final homework = Homework.fromJson(json);

      expect(homework.id, '2');
      expect(homework.title, 'Science Project');
      expect(homework.description, 'Prepare project on renewable energy');
      expect(homework.subject, 'Science');
      expect(homework.className, 'Class 9B');
      expect(homework.assignedBy, 'Mr. Rajiv Mehta');
      expect(homework.assignedDate, DateTime(2025, 9, 20));
      expect(homework.dueDate, DateTime(2025, 10, 5));
      expect(homework.attachmentUrl, 'https://example.com/science_project.pdf');
    });

    test('Homework can be converted to JSON', () {
      final homework = Homework(
        id: '3',
        title: 'English Essay',
        description: 'Write essay on education',
        subject: 'English',
        className: 'Class 11C',
        assignedBy: 'Ms. Anjali Verma',
        assignedDate: DateTime(2025, 9, 22),
        dueDate: DateTime(2025, 10, 1),
        attachmentUrl: 'https://example.com/english_essay.pdf',
      );

      final json = homework.toJson();

      expect(json['id'], '3');
      expect(json['title'], 'English Essay');
      expect(json['description'], 'Write essay on education');
      expect(json['subject'], 'English');
      expect(json['className'], 'Class 11C');
      expect(json['assignedBy'], 'Ms. Anjali Verma');
      expect(json['assignedDate'], '2025-09-22T00:00:00.000');
      expect(json['dueDate'], '2025-10-01T00:00:00.000');
      expect(json['attachmentUrl'], 'https://example.com/english_essay.pdf');
    });
  });
}