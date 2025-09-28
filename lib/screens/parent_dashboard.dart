import 'package:flutter/material.dart';
import 'fee_payment_screen.dart';

class ParentDashboard extends StatelessWidget {
  final String username;
  final String userRole;

  const ParentDashboard({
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
          title: 'Student Profile',
          icon: Icons.person,
          color: Colors.blue,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Student Profile Screen')),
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
          title: 'Grades',
          icon: Icons.grade,
          color: Colors.orange,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Grades Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Fees',
          icon: Icons.account_balance,
          color: Colors.purple,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const FeePaymentScreen(),
              ),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Messaging',
          icon: Icons.message,
          color: Colors.red,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Messaging Screen')),
            );
          },
        ),
        _buildDashboardCard(
          context,
          title: 'Notifications',
          icon: Icons.notifications,
          color: Colors.teal,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Notifications Screen')),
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