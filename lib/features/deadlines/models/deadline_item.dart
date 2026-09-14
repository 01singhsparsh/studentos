enum DeadlinePriority { high, medium, low }

enum DeadlineType { assignment, exam, project, lab, attendance, fee, event }

class DeadlineItem {
  final String id;
  final String title;
  final String subject;
  final DeadlineType type;
  final DeadlinePriority priority;
  final DateTime dueDate;
  final bool completed;

  const DeadlineItem({
    required this.id,
    required this.title,
    required this.subject,
    required this.type,
    required this.priority,
    required this.dueDate,
    this.completed = false,
  });

  int get daysRemaining => dueDate.difference(DateTime.now()).inDays;
  bool get isOverdue => DateTime.now().isAfter(dueDate) && !completed;

  Map<String, dynamic> toMap() => {
        'title': title,
        'subject': subject,
        'type': type.name,
        'priority': priority.name,
        'dueDate': dueDate.toIso8601String(),
        'completed': completed,
      };

  factory DeadlineItem.fromMap(String id, Map<String, dynamic> map) => DeadlineItem(
        id: id,
        title: map['title'],
        subject: map['subject'],
        type: DeadlineType.values.byName(map['type']),
        priority: DeadlinePriority.values.byName(map['priority']),
        dueDate: DateTime.parse(map['dueDate']),
        completed: map['completed'] ?? false,
      );
}
