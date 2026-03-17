import 'package:flutter/material.dart';
import '../models/student.dart';
import 'task_list_screen.dart';

class ProfileScreen extends StatelessWidget {
  // FIX: This const constructor allows you to call 'const ProfileScreen()'
  const ProfileScreen({super.key}); 

  @override
  Widget build(BuildContext context) {
    // Hardcoded student info for the exam
    final Student student = Student(
      name: "Collins Owusu",
      studentId: "224CS02001263 ",
      programme: "Computer Science",
      level: 300,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Text(
                student.name[0], 
                style: const TextStyle(fontSize: 40, color: Colors.white)
              ),
            ),
            const SizedBox(height: 20),
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text("Name: ${student.name}", style: const TextStyle(fontSize: 18)),
                    Text("ID: ${student.studentId}"),
                    Text("Programme: ${student.programme}"),
                    Text("Level: ${student.level}"),
                  ],
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {}, 
              child: const Text("Edit Profile")
            ),
            const SizedBox(height: 20),
            // Part B-c: Navigation to Task List
            ElevatedButton(
              onPressed: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const TaskListScreen())
              ),
              child: const Text("View Tasks"),
            ),
          ],
        ),
      ),
    );
  }
}