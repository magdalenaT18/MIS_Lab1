import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({Key? key, required this.exam}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return Scaffold(
      appBar: AppBar(
        title: Text('Детали за испитот'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.book, size: 30),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        exam.subject,
                        style: Theme.of(context).textTheme.titleLarge,
                        softWrap: true,
                        maxLines: 2,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                Row(
                  children: [
                    Icon(Icons.calendar_today),
                    Text(' ${exam.dateTime.day}/${exam.dateTime.month}/${exam.dateTime.year} '),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.access_time),
                    Text(' ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}'),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.location_on),
                    Text(' ${exam.rooms.join(", ")}'),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  '${days >= 0 && hours> 0 ? " Преостанува: $days дена, $hours часа" : "Испитот е поминат!"}',
                  style: TextStyle(
                      color: days >= 0 && hours>0 ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
