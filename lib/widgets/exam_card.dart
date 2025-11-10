import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_detail_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({Key? key, required this.exam}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);
    final cardColor = isPast ? Colors.grey[200] : Colors.blue[100];

    return Card(
      color: cardColor,
      child: ListTile(
        leading: Icon(Icons.book, color: isPast ? Colors.grey : Colors.blue),
        title: Text(exam.subject),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 6),
                Text('${exam.dateTime.day}/${exam.dateTime.month}/${exam.dateTime.year} '),
                Icon(Icons.access_time, size: 16),
                Text(' ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}'),
              ],
            ),
            Row(
              children: [
                Icon(Icons.location_on, size: 16),
                Text(' ${exam.rooms.join(", ")}'),
              ],
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ExamDetailScreen(exam: exam),
            ),
          );
        },
      ),
    );
  }
}
