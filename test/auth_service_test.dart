import 'package:flutter_test/flutter_test.dart';
import 'package:demo_apk/services/auth_service.dart';

void main() {
  group('AuthService', () {
    test('Valid admin credentials return user data', () async {
      final result = await AuthService.login('admin', 'admin123');
      
      expect(result, isNotNull);
      expect(result!['username'], 'admin');
      expect(result['role'], 'Administrator');
    });

    test('Valid teacher credentials return user data', () async {
      final result = await AuthService.login('teacher', 'teacher123');
      
      expect(result, isNotNull);
      expect(result!['username'], 'teacher');
      expect(result['role'], 'Teacher');
    });

    test('Valid parent credentials return user data', () async {
      final result = await AuthService.login('parent', 'parent123');
      
      expect(result, isNotNull);
      expect(result!['username'], 'parent');
      expect(result['role'], 'Parent');
    });

    test('Valid student credentials return user data', () async {
      final result = await AuthService.login('student', 'student123');
      
      expect(result, isNotNull);
      expect(result!['username'], 'student');
      expect(result['role'], 'Student');
    });

    test('Invalid credentials return null', () async {
      final result = await AuthService.login('invalid', 'wrong');
      
      expect(result, isNull);
    });

    test('Invalid password returns null', () async {
      final result = await AuthService.login('admin', 'wrong');
      
      expect(result, isNull);
    });
  });
}