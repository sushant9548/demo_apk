import 'package:flutter/material.dart';
import 'homework_screen.dart';
import 'leave_management_screen.dart';
import 'payroll_management_screen.dart';

class TeacherDashboard extends StatelessWidget {
  final String username;
  final String userRole;

  const TeacherDashboard({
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
          title: 'My Classes',
          icon: Icons.class_,
          color: Colors.blue,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('My Classes Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Attendance',
          icon: Icons.check_circle,
          color: Colors.green,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Attendance Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Homework',
          icon: Icons.assignment,
          color: Colors.orange,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HomeworkScreen(userRole: 'teacher'),
              ),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Exams',
          icon: Icons.quiz,
          color: Colors.purple,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Exams Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Leave Request',
          icon: Icons.time_to_leave,
          color: Colors.red,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const LeaveManagementScreen(),
              ),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Payroll',
          icon: Icons.account_balance_wallet,
          color: Colors.teal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PayrollManagementScreen(),
              ),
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