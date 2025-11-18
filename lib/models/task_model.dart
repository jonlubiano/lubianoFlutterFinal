// lib/models/task_model.dart

class Task {
  final String id;
  final String title;
  final String description;
  bool isCompleted;
  final DateTime dueDate;

  // Constructor to create a new Task object
  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.dueDate,
  });

  // Simple method to toggle the completion status of the task
  void toggleCompletion() {
    isCompleted = !isCompleted;
  }
}
