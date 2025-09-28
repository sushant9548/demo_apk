import 'package:flutter/material.dart';
import 'analytics_dashboard.dart';
import 'student_enrollment_screen.dart';
import 'class_setup_screen.dart';

class AdminDashboard extends StatelessWidget {
  final String username;
  final String userRole;

  const AdminDashboard({
    super.key,
    required this.username,
    required this.userRole,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        _buildDashboardCard(
          context,
          title: 'Dashboard Analytics',
          icon: Icons.analytics,
          color: Colors.blue,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AnalyticsDashboard(),
              ),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Student Enrollment',
          icon: Icons.person_add,
          color: Colors.green,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const StudentEnrollmentScreen(),
              ),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Teacher Management',
          icon: Icons.people,
          color: Colors.orange,
          onTap: () {
            // Navigate to teacher management
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Teacher Management Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Class Setup',
          icon: Icons.class_,
          color: Colors.purple,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ClassSetupScreen(),
              ),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Timetable',
          icon: Icons.calendar_today,
          color: Colors.red,
          onTap: () {
            // Navigate to timetable
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Timetable Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Circulars',
          icon: Icons.campaign,
          color: Colors.teal,
          onTap: () {
            // Navigate to circulars
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Circulars Screen')),
            );
          },
        ),
      ],
    );
  }

  Widget _buildDashboardCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}