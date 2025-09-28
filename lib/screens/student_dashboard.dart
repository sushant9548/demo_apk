import 'package:flutter/material.dart';
import 'homework_screen.dart';
import 'digital_library_screen.dart';

class StudentDashboard extends StatelessWidget {
  final String username;
  final String userRole;

  const StudentDashboard({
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
          title: 'Timetable',
          icon: Icons.calendar_today,
          color: Colors.blue,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Timetable Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Homework',
          icon: Icons.assignment,
          color: Colors.green,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HomeworkScreen(userRole: 'student'),
              ),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Exams',
          icon: Icons.quiz,
          color: Colors.orange,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Exams Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Attendance',
          icon: Icons.check_circle,
          color: Colors.purple,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Attendance Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Grades',
          icon: Icons.grade,
          color: Colors.red,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Grades Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Study Materials',
          icon: Icons.library_books,
          color: Colors.teal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DigitalLibraryScreen(),
              ),
            );
          },
        ),
      ],
    );
  }
        _buildDashboardCard(
          context,
          title: 'Exams',
          icon: Icons.quiz,
          color: Colors.orange,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Exams Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Attendance',
          icon: Icons.check_circle,
          color: Colors.purple,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Attendance Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Grades',
          icon: Icons.grade,
          color: Colors.red,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Grades Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Study Materials',
          icon: Icons.library_books,
          color: Colors.teal,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Study Materials Screen')),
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