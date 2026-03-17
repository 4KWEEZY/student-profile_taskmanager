class Task {
  final String title;
  final String courseCode;
  final DateTime dueDate;
  bool isComplete;

  Task({
    required this.title,
    required this.courseCode,
    required this.dueDate,
    this.isComplete = false,
  });

  // Helper to convert Task to JSON for SharedPreferences
  Map<String, dynamic> toJson() => {
        'title': title,
        'courseCode': courseCode,
        'dueDate': dueDate.toIso8601String(),
        'isComplete': isComplete,
      };

  // Helper to create Task from JSON
  factory Task.fromJson(Map<String, dynamic> json) => Task(
        title: json['title'],
        courseCode: json['courseCode'],
        dueDate: DateTime.parse(json['dueDate']),
        isComplete: json['isComplete'],
      );
}