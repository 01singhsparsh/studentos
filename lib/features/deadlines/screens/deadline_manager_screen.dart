import 'package:flutter/material.dart';
import '../../../core/widgets/glass_card.dart';
import '../models/deadline_item.dart';

class DeadlineManagerScreen extends StatelessWidget {
  const DeadlineManagerScreen({super.key});

  static final _demo = [
    DeadlineItem(
      id: '1',
      title: 'Data Structures Assignment',
      subject: 'CS301',
      type: DeadlineType.assignment,
      priority: DeadlinePriority.high,
      dueDate: DateTime.now().add(const Duration(days: 2)),
    ),
    DeadlineItem(
      id: '2',
      title: 'Physics Lab Report',
      subject: 'PH201',
      type: DeadlineType.lab,
      priority: DeadlinePriority.medium,
      dueDate: DateTime.now().add(const Duration(days: 5)),
    ),
    DeadlineItem(
      id: '3',
      title: 'Semester Fee Payment',
      subject: 'Finance',
      type: DeadlineType.fee,
      priority: DeadlinePriority.low,
      dueDate: DateTime.now().add(const Duration(days: 12)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deadlines')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('Add deadline'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: _demo.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final item = _demo[i];
          return GlassCard(
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(_iconFor(item.type), color: Theme.of(context).colorScheme.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(
                        '${item.subject} · Due in ${item.daysRemaining} days',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                PriorityChip(label: _label(item.priority)),
              ],
            ),
          );
        },
      ),
    );
  }

  static IconData _iconFor(DeadlineType t) {
    switch (t) {
      case DeadlineType.assignment:
        return Icons.assignment_outlined;
      case DeadlineType.exam:
        return Icons.school_outlined;
      case DeadlineType.project:
        return Icons.folder_outlined;
      case DeadlineType.lab:
        return Icons.science_outlined;
      case DeadlineType.attendance:
        return Icons.event_available_outlined;
      case DeadlineType.fee:
        return Icons.payments_outlined;
      case DeadlineType.event:
        return Icons.celebration_outlined;
    }
  }

  static String _label(DeadlinePriority p) {
    switch (p) {
      case DeadlinePriority.high:
        return 'High';
      case DeadlinePriority.medium:
        return 'Medium';
      case DeadlinePriority.low:
        return 'Low';
    }
  }
}
