// lib/pages/add_task_page.dart

import 'package:flutter/material.dart';
import '../models/task_model.dart';
import 'dart:math'; // Needed for random ID generation

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  void _saveTask() {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task Title cannot be empty.')),
      );
      return;
    }

    // 1. Create the new Task object
    final newTask = Task(
      id: Random().nextInt(100000).toString(), // Simple unique ID
      title: _titleController.text,
      description: _descriptionController.text,
      dueDate: DateTime.now().add(const Duration(days: 7)), // Default due date
    );

    // 2. Pass the Task object back to the HomePage
    Navigator.of(context).pop(newTask);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Task Title Input
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 4)
                ],
              ),
              child: TextField(
                controller: _titleController, // Use the controller
                decoration: const InputDecoration(
                  labelText: 'Task Title',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Description Input
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 4)
                ],
              ),
              child: TextField(
                controller: _descriptionController, // Use the controller
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Save Button calls the _saveTask method
            ElevatedButton.icon(
              onPressed: _saveTask,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Save Task'),
            ),
          ],
        ),
      ),
    );
  }
}
