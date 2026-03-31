class Reminder {
  final String id;
  final String title;
  final String type; // Medication, Appointment, Follow-up
  final DateTime dateTime;
  final String notes;
  bool isCompleted;

  Reminder({
    required this.id,
    required this.title,
    required this.type,
    required this.dateTime,
    required this.notes,
    this.isCompleted = false,
  });

  Reminder copyWith({
    String? id,
    String? title,
    String? type,
    DateTime? dateTime,
    String? notes,
    bool? isCompleted,
  }) {
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      dateTime: dateTime ?? this.dateTime,
      notes: notes ?? this.notes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
