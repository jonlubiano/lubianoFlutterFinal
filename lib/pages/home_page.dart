// lib/pages/home_page.dart

import 'package:flutter/material.dart';
import '../models/task_model.dart'; // Assuming your model is here
import '../widgets/task_card.dart'; // Assuming your task card is here
import 'dart:math'; // For generating dummy task IDs

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // *** MANAGING DATA LIST ***
  List<Task> _taskList = [
    Task(
        id: '1',
        title: 'Design Mockups',
        dueDate: DateTime.now().add(const Duration(days: 1))),
    Task(
        id: '2',
        title: 'Implement Routing',
        description: 'Create all 3 required routes.',
        dueDate: DateTime.now().add(const Duration(days: 2)),
        isCompleted: true),
    Task(
        id: '3',
        title: 'Refactor UI',
        description: 'Apply custom theme.',
        dueDate: DateTime.now().add(const Duration(days: 5))),
  ];

  void _toggleTaskCompletion(String taskId) {
    setState(() {
      final taskIndex = _taskList.indexWhere((task) => task.id == taskId);
      if (taskIndex != -1) {
        _taskList[taskIndex].toggleCompletion();
        // Simple state management: move completed task to the bottom
        final task = _taskList.removeAt(taskIndex);
        if (task.isCompleted) {
          _taskList.add(task);
        } else {
          _taskList.insert(0, task);
        }
      }
    });
  }

  // FUNCTION TO DELETE TASK
  void _deleteTask(String taskId) {
    setState(() {
      _taskList.removeWhere((task) => task.id == taskId);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task deleted successfully!')),
      );
    });
  }

  // FUNCTION TO EDIT TASK (Placeholder logic)
  void _editTask(Task taskToEdit) {
    // This is where the navigation to an edit screen would go
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Starting edit for: ${taskToEdit.title}')),
    );
  }

  // FUNCTION to add a new task (Called when returning from AddTaskPage)
  void _addNewTask(Task newTask) {
    setState(() {
      _taskList.insert(0, newTask);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow: My Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).pushNamed('/settings');
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.only(top: 10, left: 15, right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pending & In-Progress',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // *** EXPANDED WIDGET ***
            Expanded(
              child: ListView.builder(
                itemCount: _taskList.length,
                itemBuilder: (context, index) {
                  final task = _taskList[index];
                  // *** PASSING FUNCTION AS PARAMETER & TaskCard ***
                  return TaskCard(
                    task: task,
                    onToggle: _toggleTaskCompletion,
                    onDelete: _deleteTask,
                    onEdit: _editTask,
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // *** BOTTOM APP BAR (Required element) ***
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 6.0,
        color: Theme.of(context).colorScheme.primary,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Home (Current View - does nothing)
            IconButton(
                icon: const Icon(Icons.home, color: Colors.white),
                onPressed: () {}),

            // Calendar (Placeholder action)
            IconButton(
                icon: const Icon(Icons.calendar_today, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Calendar View Tapped!')));
                }),

            const SizedBox(width: 48), // Spacer for FAB

            // Profile (Placeholder action)
            IconButton(
                icon: const Icon(Icons.person, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profile View Tapped!')));
                }),

            // Settings Button (Navigates to the /settings route)
            IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: () {
                  Navigator.of(context).pushNamed('/settings');
                }),
          ],
        ),
      ),

      // *** FLOATING ACTION BUTTON (Required element) ***
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        onPressed: () async {
          // Navigate to AddTaskPage and wait for the result (the new Task object)
          final newTask = await Navigator.of(context).pushNamed('/add_task');
          if (newTask != null && newTask is Task) {
            _addNewTask(newTask);
          }
        },
        tooltip: 'Add New Task',
        child: const Icon(Icons.add, color: Colors.black),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
