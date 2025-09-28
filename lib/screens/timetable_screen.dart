import 'package:flutter/material.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timetable'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Class: 10th Grade A',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Week: Monday - Friday',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: [
                  _buildDayHeader('Mon'),
                  _buildDayHeader('Tue'),
                  _buildDayHeader('Wed'),
                  _buildDayHeader('Thu'),
                  _buildDayHeader('Fri'),
                  ..._buildTimetableSlots(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayHeader(String day) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          day,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildTimetableSlots() {
    final slots = [
      '9:00-10:00',
      '10:00-11:00',
      '11:00-12:00',
      '12:00-1:00',
      '2:00-3:00',
      '3:00-4:00',
    ];

    final subjects = [
      'Mathematics',
      'Science',
      'English',
      'Lunch',
      'Social Studies',
      'Hindi',
    ];

    final colors = [
      Colors.red.withOpacity(0.7),
      Colors.green.withOpacity(0.7),
      Colors.orange.withOpacity(0.7),
      Colors.grey.withOpacity(0.7),
      Colors.purple.withOpacity(0.7),
      Colors.teal.withOpacity(0.7),
    ];

    final List<Widget> timetableSlots = [];

    for (int i = 0; i < slots.length; i++) {
      timetableSlots.add(
        Container(
          decoration: BoxDecoration(
            color: colors[i],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              subjects[i],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }

    return timetableSlots;
  }
}