import 'package:flutter/material.dart';
import '../widgets/widget_exam.dart';
import '../models/exam_data.dart';

class ExamListScreen extends StatelessWidget {
  final String indexNumber = "216124";

  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    examList.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    var nextExam;
    for (var e in examList) {
      if (e.dateTime.isAfter(DateTime.now())) {
        nextExam = e;
        break;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(
              "Распоред за испити",
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 2),
            const Text("Индекс: 216124", style: TextStyle(fontSize: 12)),
          ],
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: examList.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.event_busy,
                      size: 56,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Нема распореди засега',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              )
            : RefreshIndicator(
                onRefresh: () async {
                  examList.sort((a, b) => a.dateTime.compareTo(b.dateTime));
                },
                child: Column(
                  children: [
                    if (nextExam != null)
                      Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 2,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.pinkAccent.shade100,
                            child: Icon(
                              Icons.event,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          title: Text(nextExam.subject ?? ''),
                          subtitle: Text(
                            "Следен: ${nextExam.dateTime.day}.${nextExam.dateTime.month} ${nextExam.dateTime.hour}:${nextExam.dateTime.minute.toString().padLeft(2, '0')}",
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.separated(
                        itemCount: examList.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final exam = examList[index];
                          return ExamCard(exam: exam);
                        },
                      ),
                    ),
                  ],
                ),
              ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              "Вкупно испити: ${examList.length}",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color:
                    Theme.of(context).textTheme.bodyMedium?.color ??
                    Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
