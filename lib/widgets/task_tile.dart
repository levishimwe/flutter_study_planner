import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;

  const TaskTile({Key? key, required this.task}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(
          task.title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (task.description != null)
              Text(task.description!),
            SizedBox(height: 4),
            Text(
              'Due: ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}',
              style: TextStyle(color: Colors.grey[600]),
            ),
            if (task.reminderTime != null)
              Text(
                'Reminder: ${task.reminderTime!.hour}:${task.reminderTime!.minute.toString().padLeft(2, '0')}',
                style: TextStyle(color: Colors.orange),
              ),
          ],
        ),
        leading: CircleAvatar(
          backgroundColor: Colors.blue,
          child: Icon(Icons.task, color: Colors.white),
        ),
      ),
    );
  }
}