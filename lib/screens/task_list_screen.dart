import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  // Part C-c: Load data from Shared Preferences
  _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksString = prefs.getString('tasks_key');
    if (tasksString != null) {
      final List<dynamic> decoded = jsonDecode(tasksString);
      setState(() {
        tasks = decoded.map((item) => Task.fromJson(item)).toList();
      });
    } else {
      // Default hardcoded list if no save exists
      setState(() {
        tasks = [
          Task(title: "Task 1", courseCode: "CS101", dueDate: DateTime.now()),
          Task(title: "Task 2", courseCode: "CS102", dueDate: DateTime.now()),
          Task(title: "Task 3", courseCode: "CS103", dueDate: DateTime.now()),
        ];
      });
    }
  }

  // Part C-c: Save data
  _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await prefs.setString('tasks_key', encoded);
  }

  void _showAddTaskDialog() {
    final titleController = TextEditingController();
    final codeController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("New Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
            TextField(controller: codeController, decoration: const InputDecoration(labelText: "Course Code")),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                tasks.add(Task(title: titleController.text, courseCode: codeController.text, dueDate: selectedDate));
              });
              _saveTasks();
              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task List")),
      floatingActionButton: FloatingActionButton(onPressed: _showAddTaskDialog, child: const Icon(Icons.add)),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return ListTile(
            title: Text(task.title),
            subtitle: Text("${task.courseCode} - ${DateFormat('dd/MM/yyyy').format(task.dueDate)}"),
            trailing: Checkbox(
              value: task.isComplete,
              onChanged: (val) {
                setState(() => task.isComplete = val!);
                _saveTasks();
              },
            ),
          );
        },
      ),
    );
  }
}