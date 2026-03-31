import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/reminder_model.dart';
import 'add_reminder_screen.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final List<Reminder> _reminders = [];

  void _addOrUpdateReminder(Reminder reminder) {
    setState(() {
      final index = _reminders.indexWhere((r) => r.id == reminder.id);
      if (index != -1) {
        _reminders[index] = reminder;
      } else {
        _reminders.add(reminder);
      }
    });
  }

  void _toggleCompletion(int index) {
    setState(() {
      _reminders[index].isCompleted = !_reminders[index].isCompleted;
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: _reminders.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.alarm_on_outlined, size: 80, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  const Text(
                    'No reminders set yet',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final result = await Navigator.push<Reminder>(
                        context,
                        MaterialPageRoute(builder: (context) => const AddReminderScreen()),
                      );
                      if (result != null) {
                        _addOrUpdateReminder(result);
                      }
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Your First Reminder'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
              itemCount: _reminders.length,
              itemBuilder: (context, index) {
                final reminder = _reminders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: Checkbox(
                      value: reminder.isCompleted,
                      onChanged: (_) => _toggleCompletion(index),
                      activeColor: primaryColor,
                    ),
                    title: Text(
                      reminder.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: reminder.isCompleted ? TextDecoration.lineThrough : null,
                        color: reminder.isCompleted ? Colors.grey : Colors.black,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${reminder.type} • ${DateFormat('MMM dd, hh:mm a').format(reminder.dateTime)}',
                          style: TextStyle(color: reminder.isCompleted ? Colors.grey : primaryColor),
                        ),
                        if (reminder.notes.isNotEmpty)
                          Text(
                            reminder.notes,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit_outlined, size: 20),
                      onPressed: () async {
                        final result = await Navigator.push<Reminder>(
                          context,
                          MaterialPageRoute(builder: (context) => AddReminderScreen(reminder: reminder)),
                        );
                        if (result != null) {
                          _addOrUpdateReminder(result);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: _reminders.isNotEmpty
          ? Padding(
              padding: const EdgeInsets.only(bottom: 80.0),
              child: FloatingActionButton(
                onPressed: () async {
                  final result = await Navigator.push<Reminder>(
                    context,
                    MaterialPageRoute(builder: (context) => const AddReminderScreen()),
                  );
                  if (result != null) {
                    _addOrUpdateReminder(result);
                  }
                },
                backgroundColor: primaryColor,
                child: const Icon(Icons.add, color: Colors.white),
              ),
            )
          : null,
    );
  }
}
