import 'package:flutter/material.dart';

class DigitalLibraryScreen extends StatelessWidget {
  const DigitalLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> studyMaterials = [
      {
        'id': '1',
        'title': 'Mathematics Textbook',
        'subject': 'Mathematics',
        'className': 'Class 10',
        'fileType': 'PDF',
        'size': '15 MB',
      },
      {
        'id': '2',
        'title': 'Science Lab Manual',
        'subject': 'Science',
        'className': 'Class 9',
        'fileType': 'PDF',
        'size': '8 MB',
      },
      {
        'id': '3',
        'title': 'English Literature',
        'subject': 'English',
        'className': 'Class 11',
        'fileType': 'EPUB',
        'size': '5 MB',
      },
      {
        'id': '4',
        'title': 'History Notes',
        'subject': 'Social Studies',
        'className': 'Class 8',
        'fileType': 'PDF',
        'size': '3 MB',
      },
      {
        'id': '5',
        'title': 'Physics Formulas',
        'subject': 'Physics',
        'className': 'Class 12',
        'fileType': 'PDF',
        'size': '2 MB',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Library'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Study Materials',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Access digital content and resources',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search study materials...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: studyMaterials.length,
                itemBuilder: (context, index) {
                  final material = studyMaterials[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.picture_as_pdf,
                          color: Colors.blue,
                          size: 30,
                        ),
                      ),
                      title: Text(
                        material['title'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),
                          Text(
                            '${material['subject']} • ${material['className']}',
                            style: const TextStyle(
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${material['fileType']} • ${material['size']}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Downloading ${material['title']}...'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.download),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}