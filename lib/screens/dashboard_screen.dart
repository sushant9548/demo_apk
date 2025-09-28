import 'package:flutter/material.dart';
import 'admin_dashboard.dart';
import 'teacher_dashboard.dart';
import 'parent_dashboard.dart';
import 'student_dashboard.dart';

class DashboardScreen extends StatelessWidget {
  final String username;
  final String userRole;

  const DashboardScreen({
    super.key,
    required this.username,
    required this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$userRole Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, $username!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Role: $userRole',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: _buildDashboardContent(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardContent(BuildContext context) {
    switch (username) {
      case 'admin':
        return AdminDashboard(username: username, userRole: userRole);
      case 'teacher':
        return TeacherDashboard(username: username, userRole: userRole);
      case 'parent':
        return ParentDashboard(username: username, userRole: userRole);
      case 'student':
        return StudentDashboard(username: username, userRole: userRole);
      default:
        return Center(
          child: Text('Welcome $userRole'),
        );
    }
  }
}