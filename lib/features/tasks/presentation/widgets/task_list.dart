import 'package:material_ui/material_ui.dart';
import 'package:to_do_app/features/tasks/data/tasks.dart';
import 'package:to_do_app/features/tasks/presentation/widgets/task_card.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  final void Function(Task task, bool value) onToggle;
  final void Function(Task task) onTap;
  final void Function(Task task) onDelete;

  const TaskList({
    super.key,
    required this.tasks,
    required this.onToggle,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TaskCard(
            title: task.title,
            description: task.description,
            reminderTime: task.reminderTime,
            isCompleted: task.isCompleted,
            onToggle: (value) => onToggle(task, value ?? false),
            onTap: () => onTap(task),
            onDelete: () => onDelete(task),
          ),
        );
      },
    );
  }
}