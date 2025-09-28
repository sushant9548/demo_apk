import 'package:flutter/material.dart';

class NoticeBoardScreen extends StatelessWidget {
  const NoticeBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notices = [
      {
        'title': 'Annual Sports Day',
        'date': '2025-10-15',
        'description':
            'The Annual Sports Day will be held on October 15th, 2025. All students are requested to participate.',
        'type': 'event',
      },
      {
        'title': 'Fee Submission Deadline',
        'date': '2025-10-10',
        'description':
            'The last date for submitting the quarterly fees is October 10th, 2025. Late fees will be applicable after this date.',
        'type': 'important',
      },
      {
        'title': 'Parent-Teacher Meeting',
        'date': '2025-10-20',
        'description':
            'Parent-Teacher Meeting will be conducted on October 20th, 2025. Parents are requested to attend.',
        'type': 'meeting',
      },
      {
        'title': 'Mid-Term Examinations',
        'date': '2025-11-05',
        'description':
            'Mid-Term Examinations will commence from November 5th, 2025. Students are advised to prepare well.',
        'type': 'exam',
      },
      {
        'title': 'School Holiday',
        'date': '2025-10-31',
        'description':
            'School will remain closed on October 31st, 2025 on account of Halloween.',
        'type': 'holiday',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notice Board'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Latest Announcements',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: notices.length,
                itemBuilder: (context, index) {
                  final notice = notices[index];
                  return _buildNoticeCard(notice);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoticeCard(Map<String, dynamic> notice) {
    Color cardColor;
    IconData icon;

    switch (notice['type']) {
      case 'event':
        cardColor = Colors.green.withOpacity(0.2);
        icon = Icons.event;
        break;
      case 'important':
        cardColor = Colors.red.withOpacity(0.2);
        icon = Icons.warning;
        break;
      case 'meeting':
        cardColor = Colors.blue.withOpacity(0.2);
        icon = Icons.meeting_room;
        break;
      case 'exam':
        cardColor = Colors.orange.withOpacity(0.2);
        icon = Icons.quiz;
        break;
      case 'holiday':
        cardColor = Colors.purple.withOpacity(0.2);
        icon = Icons.beach_access;
        break;
      default:
        cardColor = Colors.grey.withOpacity(0.2);
        icon = Icons.info;
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: Colors.blue),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      notice['title'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                notice['date'],
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                notice['description'],
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}