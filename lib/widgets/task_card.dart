// lib/widgets/task_card.dart

import 'package:flutter/material.dart';
import '../models/task_model.dart';

// *** STATELESS WIDGET (TASKCARD) ***
class TaskCard extends StatelessWidget {
  final Task task;
  final Function(String) onToggle;
  // REQUIRED: New function for handling task deletion
  final Function(String) onDelete;
  // REQUIRED: New function for handling task editing
  final Function(Task) onEdit;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete, // <-- Now required
    required this.onEdit, // <-- Now required
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          onTap: () => onToggle(task.id),
          child: ListTile(
            leading: Checkbox(
              value: task.isCompleted,
              onChanged: (bool? newValue) {
                onToggle(task.id);
              },
              activeColor: Theme.of(context).colorScheme.primary,
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration:
                    task.isCompleted ? TextDecoration.lineThrough : null,
                fontWeight: FontWeight.w600,
                color: task.isCompleted ? Colors.grey : Colors.black87,
              ),
            ),
            subtitle: task.description.isNotEmpty
                ? Text(
                    task.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  )
                : null,
            // ICON BUTTON to show Edit/Delete options
            trailing: IconButton(
              icon: const Icon(Icons.more_vert),
              color: Theme.of(context).colorScheme.primary,
              onPressed: () {
                _showTaskOptions(context, task, onDelete, onEdit);
              },
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
        ),
      ),
    );
  }
}

// Function to show the action dialog (used in TaskCard)
void _showTaskOptions(BuildContext context, Task task,
    Function(String) onDelete, Function(Task) onEdit) {
  showModalBottomSheet(
    context: context,
    builder: (BuildContext bc) {
      return Wrap(
        children: <Widget>[
          // EDIT Button
          ListTile(
            leading: const Icon(Icons.edit),
            title: const Text('Edit Task'),
            onTap: () {
              Navigator.pop(context);
              onEdit(task);
            },
          ),
          // DELETE Button
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title:
                const Text('Delete Task', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              onDelete(task.id);
            },
          ),
        ],
      );
    },
  );
}
