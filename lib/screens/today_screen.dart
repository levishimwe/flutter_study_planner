import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/storage_service.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';

class TodayScreen extends StatefulWidget {
  @override
  _TodayScreenState createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  final StorageService _storageService = StorageService();
  List<Task> _todayTasks = [];

  @override
  void initState() {
    super.initState();
    _loadTodayTasks();
  }

  Future<void> _loadTodayTasks() async {
    final allTasks = await _storageService.getTasks();
    final today = DateTime.now();
    setState(() {
      _todayTasks = allTasks.where((task) {
        return task.dueDate.year == today.year &&
               task.dueDate.month == today.month &&
               task.dueDate.day == today.day;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Today\'s Tasks'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _todayTasks.isEmpty
          ? Center(
              child: Text(
                'No tasks for today',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _todayTasks.length,
              itemBuilder: (context, index) {
                return TaskTile(task: _todayTasks[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTaskScreen()),
          );
          _loadTodayTasks();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}