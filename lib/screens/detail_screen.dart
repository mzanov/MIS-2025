import 'package:flutter/material.dart';
import '../models/exam_models.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({super.key, required this.exam});

  String timeRemaining() {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);

    if (difference.isNegative) return "Веќе поминато";

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return "$days дена, $hours часа";
  }

  String formattedDate() {
    final d = exam.dateTime;
    final minute = d.minute.toString().padLeft(2, '0');
    return "${d.day}.${d.month}.${d.year} • ${d.hour}:$minute";
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Детали за испит'),
        centerTitle: false,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: primary.withOpacity(0.1),
            child: Text(
              exam.subject.isNotEmpty ? exam.subject[0] : '?',
              style: TextStyle(color: primary),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exam.subject,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        formattedDate(),
                        style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.calendar_month, color: primary),
                      title: Text('Датум и време'),
                      subtitle: Text(formattedDate()),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.location_on, color: primary),
                      title: Text('Простории'),
                      subtitle: Text(exam.rooms.join(', ')),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Преостанато време',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),

              const SizedBox(height: 8),

              Align(
                alignment: Alignment.centerLeft,
                child: Chip(
                  backgroundColor: primary.withOpacity(0.12),
                  label: Text(
                    timeRemaining(),
                    style: TextStyle(
                      color: primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
