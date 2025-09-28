import 'package:flutter_test/flutter_test.dart';
import 'package:demo_apk/models/student.dart';

void main() {
  group('Student Model', () {
    test('Student can be created with all required fields', () {
      final student = Student(
        id: '1',
        name: 'Aarav Patel',
        className: '10th Grade',
        rollNumber: '1001',
        email: 'aarav.patel@example.com',
        phone: '+91 98765 43210',
        address: '123, MG Road, Mumbai',
        fatherName: 'Rajesh Patel',
        motherName: 'Sunita Patel',
        dateOfBirth: '2008-05-15',
        admissionDate: '2020-06-01',
        profileImage: '',
      );

      expect(student.id, '1');
      expect(student.name, 'Aarav Patel');
      expect(student.className, '10th Grade');
      expect(student.rollNumber, '1001');
    });

    test('Student can be created from JSON', () {
      final json = {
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
      };

      final student = Student.fromJson(json);

      expect(student.id, '2');
      expect(student.name, 'Aditi Sharma');
      expect(student.className, '9th Grade');
      expect(student.rollNumber, '9002');
    });

    test('Student can be converted to JSON', () {
      final student = Student(
        id: '3',
        name: 'Rohan Kumar',
        className: '11th Grade',
        rollNumber: '11003',
        email: 'rohan.kumar@example.com',
        phone: '+91 98765 43212',
        address: '789, Brigade Road, Bangalore',
        fatherName: 'Anil Kumar',
        motherName: 'Sneha Kumar',
        dateOfBirth: '2007-03-10',
        admissionDate: '2019-06-01',
        profileImage: '',
      );

      final json = student.toJson();

      expect(json['id'], '3');
      expect(json['name'], 'Rohan Kumar');
      expect(json['className'], '11th Grade');
      expect(json['rollNumber'], '11003');
    });
  });
}