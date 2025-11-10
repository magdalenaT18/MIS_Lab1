import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({Key? key}) : super(key: key);

  final List<Exam> exams =  [
    Exam(subject: 'Математика 2', dateTime: DateTime(2025, 12, 10, 10, 0), rooms: ['A1']),
    Exam(subject: 'Структурно програмирање', dateTime: DateTime(2025, 11, 30, 12, 0), rooms: ['B2']),
    Exam(subject: 'Објектно програмирање', dateTime: DateTime(2025, 11, 15, 9, 30), rooms: ['C3']),
    Exam(subject: 'Бази на податоци', dateTime: DateTime(2025, 11, 09, 09, 30), rooms: ['C2']),
    Exam(subject: 'Веб програмирање', dateTime: DateTime(2025, 11, 09, 10, 15), rooms: ['А2']),
    Exam(subject: 'Алгоритми и податочни структури', dateTime: DateTime(2025, 11, 12, 08, 00), rooms: ['B3']),
    Exam(subject: 'Мобилни информациски системи', dateTime: DateTime(2025, 11, 18, 16, 30), rooms: ['A2']),
    Exam(subject: 'Компјутерски мрежи и безбедност', dateTime: DateTime(2025, 11, 10, 18, 15), rooms: ['B2']),
    Exam(subject: 'Оперативни системи', dateTime: DateTime(2025, 11, 19, 09, 15), rooms: ['A1']),
    Exam(subject: 'Вовед во науката за податоци', dateTime: DateTime(2025, 11, 20, 10, 00), rooms: ['C2']),

  ];

  @override
  Widget build(BuildContext context) {
    final indexNumber = '223039';
    final sortedExams = List<Exam>.from(exams)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $indexNumber'),
      ),
      body: ListView(
        children: [
          ...sortedExams.map((exam) => ExamCard(exam: exam)),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.article),
              const SizedBox(width: 8),
              Text('Вкупно испити: ${sortedExams.length}'),
            ],
          ),
        ),
      ),
    );
  }
}
